<%@ page contentType="text/html;charset=UTF-8" %> 
<html> 
<head> 
   <title>Complete History</title> 
</head> 
<body> 
<h2>Complete User History</h2> 
<% 
   /* =============================== 
      1  READ COOKIE HISTORY 
      =============================== */ 
   Cookie[] cookies = request.getCookies(); 
   String cookieHistory = "No cookie history found"; 
   if (cookies != null) { 
       for (Cookie c : cookies) { 
           if (c.getName().equals("userHistory")) { 
 
               // Decode value before showing 
               cookieHistory = java.net.URLDecoder.decode(c.getValue(), "UTF-8"); 
               break; 
           } 
       } 
   } 
   /* =============================== 
       2 READ SESSION HISTORY 
      =============================== */ 
   String sessionHistory = (String) session.getAttribute("userHistory"); 
   if (sessionHistory == null) { 
       sessionHistory = "No session history found"; 
   } 
%> 
<hr> 
<h3>Cookie Stored History (Browser Side)</h3> 
<p><b><%= cookieHistory %></b></p> 
<hr> 
<h3>Session Stored History (Server Side)</h3> 
<p><b><%= sessionHistory %></b></p> 
<hr> 
<p><b>Session ID:</b> <%= session.getId() %></p> 
<br><br> 
<a href="<%= response.encodeURL("home.jsp") %>">Go Back Home</a> 
</body> 
</html>