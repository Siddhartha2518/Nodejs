<%@ page contentType="text/html;charset=UTF-8" %> 
<html> 
<head> 
   <title>Session Tracking Demo</title> 
</head> 
<body> 
<h1>Session Tracking - 3 Techniques</h1> 
<!-- ===================================================== --> 
<!—1  COOKIES SECTION                                --> 
<!-- ===================================================== --> 
<h3>1. Cookies Demo</h3> 
<% 
   // Step 1: Get all cookies from browser 
   Cookie[] cookies = request.getCookies(); 
   // Step 2: Variable to store previous history 
   String cookieHistory = "No pages visited yet"; 
   // Step 3: If cookies exist, search for our cookie 
   if (cookies != null) { 
       for (Cookie c : cookies) { 
           // Check if cookie name is "userHistory" 
           if (c.getName().equals("userHistory")) { 
 
               // Get stored value 
              // cookieHistory = c.getValue(); --changed to below 
              cookieHistory = java.net.URLDecoder.decode(c.getValue(), "UTF-8"); 
               break; 
           } 
       } 
   } 
%> 
<!-- Display Cookie History --> 
<p><b>Cookie History:</b> <%= cookieHistory %></p> 
<!-- ===================================================== --> 
<!—2  HTTP SESSION SECTION                              --> 
<!-- ===================================================== --> 
<h3>2. HttpSession Demo</h3> 
<% 
   /* 
     IMPORTANT: 
     In JSP, 'session' object already exists. 
     So we DO NOT create: 
     HttpSession session = request.getSession(); 
   */ 
   // Get history stored in session 
   String sessionHistory = (String) session.getAttribute("userHistory"); 
   // If session is new 
   if (sessionHistory == null) { 
       sessionHistory = "New Session - No pages visited"; 
   } 
%> 
<!-- Display Session Data --> 
<p><b>Session History:</b> <%= sessionHistory %></p> 
<!-- Display Unique Session ID --> 
<p><b>Session ID:</b> <%= session.getId() %></p> 
<!-- ===================================================== --> 
<!—3 URL REWRITING SECTION                             --> 
<!-- ===================================================== --> 
<h3>3. URL Rewriting Demo</h3> 
<!-- 
request.getRequestedSessionId() 
Shows session id coming from URL (if cookies disabled) --> 
<p><b>Session ID from URL:</b> <%= request.getRequestedSessionId() %></p> 
<hr> 
<!-- ===================================================== --> 
Ace Engineering College Department of Computer Science and Engineering 
 
99 
 
<!-- NAVIGATION LINKS                                      --> 
<!-- ===================================================== --> 
<!-- 
response.encodeURL() 
Automatically adds session ID in URL if needed --> 
<a href="<%= response.encodeURL("page1.jsp") %>">Page 1</a> | 
<a href="<%= response.encodeURL("page2.jsp") %>">Page 2</a> | 
<a href="<%= response.encodeURL("page3.jsp") %>">Page 3</a> | 
<a href="<%= response.encodeURL("showHistory.jsp") %>">Show Complete History</a> 
<br><br> 
<a href="<%= response.encodeURL("home.jsp") %>">Home</a> 
</body> 
</html> 
