<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
</head>
<body>
<div id=content >
<div id=navigation><a href="#">首页</a><a href="#">使用教程</a><a href="dybbs/">问题反馈</a><a>建筑电气</a><a href="calculator.asp" target=_blank>计算器</a></div>

<div><% if session("passed")=true then %>
欢迎 &nbsp;<% response.write session("username") %>&nbsp;同学使用本系统&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="userinfo.asp">编辑信息</a>&nbsp;&nbsp;&nbsp;&nbsp;<a href="changepassword.asp">账户安全</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
</div>
<div id=left>
<table>
<tr><td><a href="usercenter.asp">用户中心</a></td></tr>
<tr><td><a href="newproject.asp">新建工程</a></td></tr>
<tr><td><a href="myproject.asp">我的工程</a></td></tr>
<tr><td><a href="newexperiment.asp">新建实验</a></td></tr>
<tr><td><a href="myexperiment.asp">我的实验</a></td></tr>
<tr><td>我要分享</td></tr>

</table>
</div>
<%
if session("username")<>"" then
Set Objrs0 = Server.CreateObject("ADODB.Recordset")
sql0= "select * from T_project where username='"&session("username")&"'"
Objrs0.Open sql0,Conn,2,2
%>
<div id=right> 
<div align=center width=70%>
<form method=post name=newproject action="">
<table>
<tr><td>实验名称</td><td><input type=text name=experimentname id=experimentname></td></tr>
<tr><td>实验类别</td><td><select name=experimenttype id=experimenttype>
<option value="含水率实验">含水率实验</option>
<option value="密度实验">密度实验</option>
<option value="液塑限实验">液塑限实验</option>
<option value="抗剪实验">抗剪实验</option>
<option value="固结实验">固结实验</option>
<option value="三轴实验">三轴实验</option>
</select></td></tr>
<tr><td>所属工程</td><td><select name=projectname id=projectname>
<% do until Objrs0.EOF %>
<option value="<% =Objrs0("projectname") %>"><% =Objrs0("projectname") %></option>
<%  Objrs0.MoveNext
  Loop %>
</select></td></tr>
<tr><td>实验人员</td><td><input type=text name=experimentcharge id=experimentlocation></td></tr>
<tr><td>指导老师</td><td><input type=text name=experimenttutor id=experimentlocation></td></tr>
<tr><td><input type=submit value="创建"></td><td><input type=reset value="修改"></td></tr>
</table></form>
</div>





<%
dim ename,elocation,echarge,etutor
ename=request.form("experimentname")
etype=request.form("experimenttype")
eproject=request.form("projectname")
echarge=request.form("experimentcharge")
etutor=request.form("experimenttutor")
response.write ename
response.write etype
response.write echarge
response.write etutor



if ename<>"" then
Set Objrs = Server.CreateObject("ADODB.Recordset")
Objrs.Open "T_experiment",Conn,2,2
Objrs.Addnew()
Objrs("username")=session("username")
Objrs("experimentname")=ename
Objrs("experimenttype")=etype
Objrs("projectname")=eproject
Objrs("nameincharge")=echarge
Objrs.Update()
end if
end if
%>
<div>
<%
Set Objrs2 = Server.CreateObject("ADODB.Recordset")
sql2= "select * from T_experiment where username='"&session("username")&"'"
Objrs2.Open sql2,Conn,2,2 
%>
<p>刚添加的实验</p>
<table border=1px width=480px>
<tr>
<td>用户名</td>
<td>工程名</td>
<td>实验名称</td>
<td>实验人员</td>
<td>实验种类</td>
<td><input type=button value="修改"></td></tr>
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
