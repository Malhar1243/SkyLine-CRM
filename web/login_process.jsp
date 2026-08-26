<%
  String uname=request.getParameter("uname");
  String pass=request.getParameter("pass");
  
  if(uname.equals("admin")  && pass.equals("admin"))
  {
      response.sendRedirect("admin_dashboard.jsp");
  }
  
  else if(uname.equals("malhar")  && pass.equals("admin"))
  {
      response.sendRedirect("emp_dashboard.jsp");
  }
    
  else if(uname.equals("shivam")  && pass.equals("shivam@123"))
  {
      response.sendRedirect("emp_dashboard.jsp");
  }
      
  else if(uname.equals("aaryan")  && pass.equals("aaryan@123"))
  {
      response.sendRedirect("emp_dashboard.jsp");
  }
  
   else if(uname.equals("atharva")  && pass.equals("atharva@123"))
  {
      response.sendRedirect("emp_dashboard.jsp");
  }
  else
  {
      response.sendRedirect("InvalidUser.jsp");
  }
      
    
    
%>