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
  
  <h1><b>Add Student </b><h1>
  
 <p>Enter roll no.</p>
  <input type ="number" name="rno" />
  <br>
   <p>Enter Name :</p>
  <input type ="text" name="na" />
<br>
    <p>Enter sub marks 1 :</p>
 <input type ="number" name="s1" />
<br>
    <p>Enter sub marks 2 :</p>
 <input type ="number" name="s2" />
<br>
  <p>Enter sub marks 3 :</p>
<input type ="number" name="s3"/>
<br><br>
<input type ="submit"  value="Save" name="btn" class="wo"/>
<br><br>
 <%
try{
        if(request.getParameter("btn")!=null){

           int rno= Integer.parseInt(request.getParameter("rno"));
           String name = request.getParameter("na");
           int s1 = Integer.parseInt(request.getParameter("s1"));
           int s2 = Integer.parseInt(request.getParameter("s2"));
           int s3 = Integer.parseInt(request.getParameter("s3"));
           String regex = "^[a-zA-Z\\s]*$";



         if (rno > 0 && rno <= 20){      

        if ( (name.length() <= 1 || !name.matches(regex))) {
            out.println("Name should not Contain a Special characters,numbers nor a Single alphabet<br>");
        }   
  else{ 
//===================================================================
           try{
       DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
       String url ="jdbc:mysql://localhost:3306/myper";
       String un ="root";
       String pw="root";
       Connection con = DriverManager.getConnection(url,un,pw);
      String sql ="insert into student values(?,?,?,?,?)";
	if(s1>=0 && s1 <=100 && s2>=0 && s2 <=100 && s3>=0  && s3 <=100){
      PreparedStatement pst=con.prepareStatement(sql);
      pst.setInt(1,rno);
      pst.setString(2,name);
      pst.setInt(3,s1);
      pst.setInt(4,s2);
      pst.setInt(5,s3);
      pst.executeUpdate();
     out.println("record inserted<br>");
}
else{
	 out.println("The marks should be in between 0 t0 100 <br>");
}
      con.close();
    
    
   
    }

   catch(Exception e){
     out.println("Record already exists<br>");
    }
}
}
//========

else{
out.println("Enter roll number between 1 and 20<br>");
}
}
}

catch(Exception e){
  out.println("Enter all the fields <br>");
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