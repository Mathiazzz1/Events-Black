package com.eventsadmin.controllers;
import jakarta.servlet.annotation.WebServlet;import jakarta.servlet.http.*;import java.io.IOException;
@WebServlet(name="LogoutServlet",urlPatterns="/auth/logout")
public class LogoutServlet extends HttpServlet{protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws IOException{HttpSession s=req.getSession(false);if(s!=null)s.invalidate();resp.sendRedirect(req.getContextPath()+"/login.jsp");}}