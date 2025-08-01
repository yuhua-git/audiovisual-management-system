package com.ruoyi.audiovisual.component;

import com.ruoyi.audiovisual.domain.AvDevice;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Socket;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;

/**
 * 设备连接池组件，管理与USR-TCP232-304等设备的TCP连接
 */
@Component
public class DeviceConnectionPool {
    private static final Logger logger = LoggerFactory.getLogger(DeviceConnectionPool.class);
    
    // 连接池：key=设备ID，value=TCP连接
    private final Map<Long, Socket> connectionMap = new ConcurrentHashMap<>();
    
    // 最大重试次数
    private static final int MAX_RETRY = 3;
    
    // 连接超时时间（毫秒）
    private static final int CONNECT_TIMEOUT = 3000;
    
    // 读取超时时间（毫秒）
    private static final int READ_TIMEOUT = 1000;

    /**
     * 获取设备连接，如果不存在则创建
     */
    public Socket getConnection(AvDevice device) throws IOException {
        if (device == null || device.getId() == null) {
            throw new IllegalArgumentException("设备信息不能为空");
        }
        
        Long deviceId = device.getId();
        
        // 检查连接是否存在且有效
        if (connectionMap.containsKey(deviceId)) {
            Socket socket = connectionMap.get(deviceId);
            if (socket != null && socket.isConnected() && !socket.isClosed()) {
                return socket;
            }
        }
        
        // 创建新连接
        Socket socket = createConnection(device);
        connectionMap.put(deviceId, socket);
        return socket;
    }

    /**
     * 创建设备连接
     */
    private Socket createConnection(AvDevice device) throws IOException {
        Socket socket = null;
        int retryCount = 0;
        
        while (retryCount < MAX_RETRY) {
            try {
                socket = new Socket();
                // 连接设备
                socket.connect(new java.net.InetSocketAddress(device.getIpAddress(), device.getPort()), CONNECT_TIMEOUT);
                // 设置读取超时
                socket.setSoTimeout(READ_TIMEOUT);
                logger.info("设备[{}]连接成功，IP:{}:{}", device.getDeviceName(), device.getIpAddress(), device.getPort());
                return socket;
            } catch (IOException e) {
                retryCount++;
                logger.error("设备[{}]连接失败，第{}次重试，IP:{}:{}，错误:{}", 
                        device.getDeviceName(), retryCount, device.getIpAddress(), device.getPort(), e.getMessage());
                
                if (socket != null) {
                    try {
                        socket.close();
                    } catch (IOException ex) {
                        // 忽略关闭异常
                    }
                }
                
                if (retryCount >= MAX_RETRY) {
                    throw new IOException("设备连接失败，已达到最大重试次数", e);
                }
                
                // 重试前等待一段时间
                try {
                    TimeUnit.MILLISECONDS.sleep(1000 * retryCount);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    throw new IOException("连接重试被中断", ie);
                }
            }
        }
        
        throw new IOException("设备连接失败，未知错误");
    }

    /**
     * 测试设备连接是否有效
     */
    public boolean testConnection(AvDevice device) {
        if (device == null) {
            return false;
        }
        
        Socket socket = null;
        try {
            socket = new Socket();
            socket.connect(new java.net.InetSocketAddress(device.getIpAddress(), device.getPort()), CONNECT_TIMEOUT);
            socket.close();
            return true;
        } catch (Exception e) {
            logger.warn("设备[{}]连接测试失败，IP:{}:{}，错误:{}", 
                    device.getDeviceName(), device.getIpAddress(), device.getPort(), e.getMessage());
            return false;
        } finally {
            if (socket != null && !socket.isClosed()) {
                try {
                    socket.close();
                } catch (IOException e) {
                    // 忽略关闭异常
                }
            }
        }
    }

    /**
     * 发送指令到设备
     */
    public String sendCommand(AvDevice device, String command) throws IOException {
        Socket socket = null;
        OutputStream os = null;
        InputStream is = null;
        
        try {
            // 获取连接
            socket = getConnection(device);
            os = socket.getOutputStream();
            is = socket.getInputStream();
            
            // 发送指令
            logger.info("向设备[{}]发送指令:{}", device.getDeviceName(), command);
            os.write(command.getBytes("UTF-8"));
            os.flush();
            
            // 读取响应
            byte[] buffer = new byte[1024];
            int len = is.read(buffer);
            if (len > 0) {
                String response = new String(buffer, 0, len, "UTF-8");
                logger.info("设备[{}]响应:{}", device.getDeviceName(), response);
                return response;
            }
            
            return "";
        } catch (IOException e) {
            // 连接异常，移除无效连接
            if (device.getId() != null) {
                closeConnection(device.getId());
            }
            logger.error("向设备[{}]发送指令失败", device.getDeviceName(), e);
            throw e;
        } finally {
            // 输入输出流不需要关闭，由连接池管理
        }
    }

    /**
     * 关闭设备连接
     */
    public void closeConnection(Long deviceId) {
        if (deviceId == null) {
            return;
        }
        
        Socket socket = connectionMap.remove(deviceId);
        if (socket != null && !socket.isClosed()) {
            try {
                socket.close();
                logger.info("设备[{}]连接已关闭", deviceId);
            } catch (IOException e) {
                logger.error("关闭设备[{}]连接失败", deviceId, e);
            }
        }
    }

    /**
     * 关闭所有连接
     */
    public void closeAllConnections() {
        for (Long deviceId : connectionMap.keySet()) {
            closeConnection(deviceId);
        }
        connectionMap.clear();
    }
}
