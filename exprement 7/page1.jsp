<%@ page contentType="text/html;charset=UTF-8" %> 
<html> 
<body> 
<h2>You visited Page 1</h2> 
<% 
   /* =============================== 
      1 UPDATE COOKIE 
      =============================== */ 
   // Get existing cookies 
   Cookie[] cookies = request.getCookies(); 
   String cookieHistory = "Page1"; 
   if (cookies != null) { 
       for (Cookie c : cookies) { 
           if (c.getName().equals("userHistory")) { 
            cookieHistory = java.net.URLDecoder.decode(c.getValue(), "UTF-8") + "-Page1"; 
               break; 
           } 
       } 
   } 
   // Create new updated cookie 
   Cookie historyCookie = new Cookie("userHistory", cookieHistory); 
   historyCookie.setMaxAge(60 * 60);   // 1 hour 
   response.addCookie(historyCookie); 
   /* =============================== 
 
      2 UPDATE SESSION 
      =============================== */ 
   String sessionHistory = (String) session.getAttribute("userHistory"); 
   if (sessionHistory == null) { 
       sessionHistory = "Page 1"; 
   } else { 
       sessionHistory = sessionHistory + ", Page 1"; 
   } 
   session.setAttribute("userHistory", sessionHistory); 
%> 
<p><b>Updated Cookie History:</b> <%= cookieHistory %></p> 
<p><b>Updated Session History:</b> <%= sessionHistory %></p> 
<br> 
<a href="<%= response.encodeURL("home.jsp") %>">Go Back Home</a> 
</body> 
</html>