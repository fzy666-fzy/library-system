package com.filter;

import com.bean.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(filterName = "LoginFilter", urlPatterns = {"/*"})
public class LoginFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("【LoginFilter】初始化");
    }
    
    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) 
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) resp;
        
        String uri = request.getRequestURI();
        String contextPath = request.getContextPath();
        String path = uri.substring(contextPath.length());
        
        System.out.println("【LoginFilter】过滤路径: " + path);
        
        // 排除不需要过滤的路径
        if (path.startsWith("/jsp/login.jsp") || 
            path.startsWith("/jsp/register.jsp") ||
            path.startsWith("/css/") || 
            path.startsWith("/js/") || 
            path.startsWith("/images/") ||
            path.equals("/login") || 
            path.equals("/register") ||
            path.equals("/") ||
            path.equals("") ||
            path.contains("/test")) {
            System.out.println("【LoginFilter】放行路径: " + path);
            chain.doFilter(req, resp);
            return;
        }
        
        HttpSession session = request.getSession(false);
        User user = null;
        if (session != null) {
            user = (User) session.getAttribute("user");
            System.out.println("【LoginFilter】Session中用户: " + (user != null ? user.getUsername() : "null"));
        }
        
        // 如果用户未登录，重定向到登录页
        if (user == null) {
            System.out.println("【LoginFilter】用户未登录，重定向到登录页");
            response.sendRedirect(contextPath + "/jsp/login.jsp");
            return;
        }
        
        String userRole = user.getRole();
        System.out.println("【LoginFilter】用户角色: " + userRole);
        
        // 权限检查
        if (path.startsWith("/admin/") || path.startsWith("/jsp/admin/")) {
            if (!"admin".equals(userRole)) {
                System.out.println("【LoginFilter】非管理员访问管理员页面，重定向到读者中心");
                response.sendRedirect(contextPath + "/reader/center");
                return;
            }
        }
        
        if (path.startsWith("/reader/") || path.startsWith("/jsp/reader/")) {
            if (!"reader".equals(userRole)) {
                System.out.println("【LoginFilter】管理员访问读者页面，重定向到管理员首页");
                response.sendRedirect(contextPath + "/admin/main");
                return;
            }
        }
        
        // 修复：对于图书查询，直接放行，不进行重定向判断
        if (path.equals("/book/query") || path.startsWith("/book/query?")) {
            chain.doFilter(req, resp);
            return;
        }
        
        chain.doFilter(req, resp);
    }
    
    @Override
    public void destroy() {
        System.out.println("【LoginFilter】销毁");
    }
}