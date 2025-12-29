<%@ page import ="java.sql.*"%>


<html>
<head>    <title>Student Management System</title>
<style>

*{font-size:40px;}
body{background-color:lightyellow;}

form {
  background-color:lightyellow;
  margin: auto;
  width: 45%;
  border: 2px solid;
  padding: 50px;
}
.wo:hover{
  background-color: #4CAF50;
  color: white;
  cursor: pointer;}
body{background-color:#ADD8E6;}f

</style>
</head>
<body>
<center>
<form>
<br>
<h1>View Page</h1>
<br>
<table border="5" style="width:50%">
<tr>
  <th>Rno</th>
  <th>Name</th>
  <th>Subject 1</th>
  <th>Subject 2</th>
<th>Subject 3</th>
</tr>
<%
  
   
   try{
       DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
        String url ="jdbc:mysql://localhost:3306/myper";
       String un ="root";
       String pw="root";
       Connection con = DriverManager.getConnection(url,un,pw);
      String sql ="select * from student";
      Statement stmt = con.createStatement();
      ResultSet rs = stmt.executeQuery(sql);
      while(rs.next()){
         int rno = rs.getInt(1);
         String name =rs.getString(2);
         int s1 = rs.getInt(3);
         int s2 = rs.getInt(4);
         int s3 = rs.getInt(5);

%>
<tr style="text-align:center;">
 <td><%=rno %></td>
<td><%=name %></td>
<td><%=s1 %></td>
<td><%=s2 %></td>
<td><%=s3 %></td>

</tr>

<% 
   }
     
     
   
    }
   catch(SQLException e){
     out.println("issue "+e);
    }


  
%>

</table>
<br><br>
 <input type="submit" value="Back" name ="btn" class="wo"/>
 <%
 if(request.getParameter("btn")!=null){
     
      response.sendRedirect("index.jsp");
     
  }%>
</form>
</center>
</body
</html>