<!--#include file="conn.asp"-->
<%@ language=vbscript%>
<% dim c1,c2,c3,d1,d2,d3
dim k,k1,k2,k3 
c1=request.form("wv1")
c2=request.form("wv2")
c3=request.form("wv3")
d1=request.form("dep1")
d2=request.form("dep2")
d3=request.form("dep3")
if c1= "" or c2= "" or c3= "" or d1= "" or d2= "" or d3= "" then 
 response.redirect("yesuxian.html")
 response.end
else
c11=CSng(c1)
c22=CSng(c2)
c33=CSng(c3)
d11=CSng(d1)
d22=CSng(d2)
d33=CSng(d3)

k1=FormatNumber((d33-d22)/(c33-c22),2)
k2=FormatNumber((d33-d11)/(c33-c11),2)
end if
%>
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
</head>
<body>
<div id=content >
<div id=head><img src="images/banner.jpg"></div>
<div id=navigation><a href="#">首页</a><a href="#">使用教程</a><a href="dybbs/">问题反馈</a><a>建筑电气</a><a href="calculator.asp" target=_blank>计算器</a></div>

<div><% if session("passed")=true then %>
欢迎 &nbsp;<% response.write session("username") %>&nbsp;同学使用本系统&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
</div>
<div id=left>
<table>
<tr><td><a href="userinfo.asp">个人信息</a></td></tr>
<tr><td><a href="newproject.asp">新建工程</a></td></tr>
<tr><td><a href="myproject.asp">我的工程</a></td></tr>
<tr><td><a href="newexperiment.asp">新建实验</a></td></tr>
<tr><td><a href="myexperiment.asp">我的实验</a></td></tr>
<tr><td>我要分享</td></tr>

</table>
</div>
<div id=right> 
<div>
<%

Set Objrs1 = Server.CreateObject("ADODB.Recordset")
sql1= "select * from T_project where username='"&session("username")&"'"
Objrs1.Open sql1,Conn,2,2 
%>
<p>当前工程</p>
<table border=1px width=480px>
<tr>
<td>用户名</td>
<td>工程名</td>
<td>工程地点</td>
<td>负责人</td>
<td>指导老师</td>
<td><input type=button value="修改"></td></tr>
<%
  do until Objrs1.EOF
%>

<tr>
<td><% =Objrs1("username") %></td>
<td><% =Objrs1("projectname") %></td>
<td><% =Objrs1("location") %></td>
<td><% =Objrs1("nameincharge") %></td>
<td><% =Objrs1("tutor") %></td>
<td><input type=button value="修改"></td></tr>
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
<p>当前实验</p>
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
</table><br>
<table border="2">
<caption>液限塑限测定实验数据处理结果</caption>
<tr><td><% response.write "你输入的试样一含水量:" %></td><td><% response.write c1 %> </td><td><% response.write "入土深度:" %></td><td><% response.write d1 %> </td></tr>
<tr><td><% response.write "你输入的试样二含水量:" %></td><td><% response.write c2 %> </td><td><% response.write "入土深度:" %></td><td><% response.write d2 %> </td></tr>
<tr><td><% response.write "你输入的试样三含水量:" %></td><td><% response.write c3 %> </td><td><% response.write "入土深度:" %></td><td><% response.write d3 %>  </td></tr> 
<tr><td><% response.write "该土试样的液限为:" %></td><td><% response.write FormatPercent(k1) %> </td><td><% response.write "该土试样的塑限为:" %></td><td><% response.write FormatPercent(k2) %> </td></tr>
</table></div>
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