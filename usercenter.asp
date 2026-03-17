<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
</head>
<body>
<div id=content >
<div id=navigation><a href="http://www.eedu.xyz/">首页</a><a href="http://www.eedu.xyz/">使用教程</a><a href="dybbs/">问题反馈</a><a href="http://www.eedu.xyz/jingpinke/">建筑电气</a><a href="createimage.asp" target="_blank">创建图片</a><a href="game.html">休闲游戏</a></div>

<div><% if session("passed")=true then %>
欢迎 &nbsp;<% response.write session("username") %>&nbsp;同学使用本系统&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="userinfo.asp">编辑信息</a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="changepassword.asp">账户安全</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
</div>
<div id=left>
<table>
<tr><td><a href="usercenter.asp">个人中心</a></td></tr>
<tr><td><a href="usercenter.asp">实验教程</a></td></tr>
<tr><td><a href="newproject.asp">新建工程</a></td></tr>
<tr><td><a href="myproject.asp">我的工程</a></td></tr>
<tr><td><a href="newexperiment.asp">新建实验</a></td></tr>
<tr><td><a href="myexperiment.asp">我的实验</a></td></tr>
<tr><td>我要分享</td></tr>

</table>
</div>
<%
Set Objrs = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_users where username='"&session("username")&"'"
Objrs.Open sql,Conn,2,2
%>
<div id=right> 
<div><p>你的基础资料&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;消息</p>
<table border=1px width=480px>
<tr>
<td>用户名</td>
<td>姓名</td>
<td>学校</td>
<td>电子邮箱</td>
<td>操作</td></tr>
<%
  do until Objrs.EOF
%>

<tr>
<td><% =Objrs("username") %></td>
<td><% =Objrs("name") %></td>
<td><% =Objrs("college") %></td>
<td><% =Objrs("email") %></td>
<td><a href="userinfo.asp" >修改资料</a></td></tr>
<%
  Objrs.MoveNext
  Loop
%>
</table><br></div>

<div>
<%
Set Objrs1 = Server.CreateObject("ADODB.Recordset")
sql1= "select * from T_project where username='"&session("username")&"'"
Objrs1.Open sql1,Conn,2,2 
%>
<p>我的工程</p>
<table border=1px width=480px>
<tr>
<td>用户名</td>
<td>工程名称</td>
<td>工程地点</td>
<td>负责人</td>
<td>指导老师</td>
<td><a href="newproject.asp" >新建工程</a></td></tr>
<%
  do until Objrs1.EOF
%>

<tr>
<td><% =Objrs1("username") %></td>
<td><% =Objrs1("projectname") %></td>
<td><% =Objrs1("location") %></td>
<td><% =Objrs1("nameincharge") %></td>
<td><% =Objrs1("tutor") %></td>
<td><a href="userinfo.asp" >修改资料</a></td></tr>
<%
  Objrs1.MoveNext
  Loop
%>
</table><br>
</div>

<div>
<%
Set Objrs2 = Server.CreateObject("ADODB.Recordset")
sql2= "select * from T_experiment where username='"&session("username")&"'"
Objrs2.Open sql2,Conn,2,2 
%>
<p>我的实验</p>
<table border=1px width=480px>
<tr>
<td>用户名</td>
<td>工程名称</td>
<td>实验名称</td>
<td>实验人员</td>
<td>实验类别</td>
<td><a href="newexperiment.asp">新建实验</a></td></tr>
<%
  do until Objrs2.EOF
%>

<tr>
<td><% =Objrs2("username") %></td>
<td><% =Objrs2("projectname") %></td>
<td><% =Objrs2("experimentname") %></td>
<td><% =Objrs2("nameincharge") %></td>
<td><% =Objrs2("experimenttype") %></td>
<td><input type=button value="修改"></td></tr>
<%
  Objrs2.MoveNext
  Loop
%>
</table><br></div>
</div>

<% else 
response.redirect "index.asp" 
response.end
end if
%>
<br><br><br><br><br><br>
</div>
<div id=foot>
友情连接：<a href="http://jiangong.sqnc.edu.cn" target=_blank>建工学院</a>&nbsp;&nbsp;&nbsp;<a href="http://123.57.18.182/jingpinke/" target=_blank>建筑电气</a>&nbsp;&nbsp;&nbsp<a href=http://123.57.18.182/dybbs/ target=_blank>论坛</a>
</div>

</body>
