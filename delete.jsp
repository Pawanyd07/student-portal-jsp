<%@ page import ="java.sql.*"%>
<html>
<head>
    <title>Student Management System</title>
      <style>

 *{font-size:25px;}
  body{background-color:#ADD8E6;}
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


       </style>
</head>

<body>
<div class ="container">
  <center>

<form>
  
  <h1><b>Delete Student </b><h1>
  
 <p>Enter roll no.</p>
  <input type ="number" name="rno"/>
 <br><br>
<input type ="submit"  value="Delete" name="btn" class="wo"/>
<br><br>
 <%try{

   if(request.getParameter("btn")!=null){
    int rno = Integer.parseInt(request.getParameter("rno"));
//===================================

   
   try {
    DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
    String url = "jdbc:mysql://localhost:3306/myper";
    String un = "root";
    String pw = "root";
    Connection con = DriverManager.getConnection(url, un, pw);

    String selectSql = "SELECT COUNT(*) FROM student WHERE rno=?";
    PreparedStatement selectPst = con.prepareStatement(selectSql);
    selectPst.setInt(1, rno);
    ResultSet result = selectPst.executeQuery();
    result.next();
    int count = result.getInt(1);

    if (count > 0) {
        String deleteSql = "DELETE FROM student WHERE rno=?";
        PreparedStatement deletePst = con.prepareStatement(deleteSql);
        deletePst.setInt(1, rno);
        deletePst.executeUpdate();
        out.println("Record Deleted<br>");
    } else {
        out.println("ID doesn't exist.<br>");
    }

    con.close();
} catch (SQLException e) {
    out.println("Issue: " + e.getMessage());
}


  }}

 catch(Exception e){
     out.println("Enter the roll no.<br>");
    }
     
        %>
<input type="submit" value="Back" name ="btn1"  class="wo"/>
 <%
 if(request.getParameter("btn1")!=null){
     
      response.sendRedirect("index.jsp");
     
  }%>
</form>
</center>
 

 
</div>
</body>
</html>