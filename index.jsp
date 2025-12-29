<%@ page import ="java.sql.*"%>
<html>
<head>
    <title>Student Management System</title>
      <style>
body {
  background-color:#FFD580;
}
 *{font-size:40px;
     }
.button {
  background-color:#FFFFE0 ;
  border: solid;
  border-radius: 12px;
  color: black;
  padding: 15px 35px;
  text-align: center;  
  text-decoration: none;
  display: inline-block;
  font-size: 16px;
  margin: 4px 3px;
  cursor: pointer;
}
.button:hover {
  background-color: #4CAF50;
  color: white;
}
.center {
  background-color:lightblue;
  margin: auto;
  width: 30%;
  border: 2px solid;
  padding: 50px;
}

       </style>
</head>

<body background-color:#C4A484;><br>

  <center>
<div class ="center">
<br>
  <h1>SMS(Student Management System)</h1>
 <br>
  <a href="./add.jsp" class="button">Add</a>
  <a href="./view.jsp"" class="button">View</a>
<br><br>
 <a href="./update.jsp" class="button">Update</a>
 <a href="./delete.jsp" class="button">Delete</a>
</div>
</center>

</body>
</html>