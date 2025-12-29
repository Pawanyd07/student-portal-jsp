<%@ page import ="java.sql.*"%>
<html>
<head>
    <title>Student Management System</title>
      <style>

 *{font-size:25px;}
  body{background-color:#90EE90;}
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
  
  <h1>Update Student<h1>
  
 <p>Enter roll no.</p>
  <input type ="number" name="rno"/>
  <br>
   <p>Enter Name :</p>
  <input type ="text" name="na"/>
<br>
    <p>Enter sub marks 1 :</p>
 <input type ="number" name="s1" />
<br>
    <p>Enter sub marks 2 :</p>
 <input type ="number" name="s2"/>
<br>
  <p>Enter sub marks 3 :</p>
<input type ="number" name="s3"/>
<br><br>
<input type ="submit"  value="Save" name="btn" class="wo"/>
<br><br>

  
 <%try{
        if(request.getParameter("btn")!=null){
           int rno= Integer.parseInt(request.getParameter("rno"));
           String name = request.getParameter("na");
           int s1 = Integer.parseInt(request.getParameter("s1"));
           int s2 = Integer.parseInt(request.getParameter("s2"));
           int s3 = Integer.parseInt(request.getParameter("s3"));
           boolean exist= true;
           String regex = "^[a-zA-Z\\s]*$";

        if ( (name.length() <= 1 || !name.matches(regex))) {
            out.println("Name should not Contain a Special characters,numbers nor a Single alphabet<br>");
        }
           
else{          
//===================================================================

try {
    DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
    String url = "jdbc:mysql://localhost:3306/myper";
    String un = "root";
    String pw = "root";
    Connection con = DriverManager.getConnection(url, un, pw);

    // Check if the ID exists
    String selectSql = "SELECT COUNT(*) FROM student WHERE rno=?";
    PreparedStatement selectPst = con.prepareStatement(selectSql);
    selectPst.setInt(1, rno);
    ResultSet result = selectPst.executeQuery();
    result.next();
    int count = result.getInt(1);

    if (count > 0) {
        // Update the record and set the marks
        String updateSql = "UPDATE student SET name=?, s1=?, s2=?, s3=? WHERE rno=?";
//=================	
       if(s1 >=0 && s1 <=100 && s2 >=0 && s2 <=100 && s3 >=0 && s3 <=100){
               PreparedStatement updatePst = con.prepareStatement(updateSql);
               updatePst.setString(1, name);
               updatePst.setInt(2, s1);
               updatePst.setInt(3, s2);
               updatePst.setInt(4, s3);
               updatePst.setInt(5, rno);
               updatePst.executeUpdate();
               out.println("Record updated.<br>");
           }
       else {
             out.println("The marks should be in between 0 to 100. The record not updated <br>");
	
         }
//=============
}
else {
        out.println("ID doesn't exist.<br>");
	
    }


    con.close();

} catch (SQLException e) {
    out.println("Issue: " + e.getMessage());
}
}

}

}
 catch (Exception e) {
    out.println("Enter all the information correctly.<br>");
}


        %>
<input type="submit" value="Back" name ="btn1" class="wo"/>
 <%
 if(request.getParameter("btn1")!=null){
     
      response.sendRedirect("index.jsp");
     
  }%>
</form>
</center>
 

 
</div>
</body>
</html>