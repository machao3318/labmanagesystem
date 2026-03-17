<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
<script>
<!--
function
 checkUser(str){
    var re = /^[a-zA-z]\w{3,15}$/;
    if(re.test(str)){
        userregistation.password.focus();
    }else{
        alert("用户名格式错误");
          userregistation.username.value==""
           userregistation.username.focus();
          return false; 
  
    }          
}
function checkregister(){
if(userregistation.username.value=="")
{alert("用户名不能为空！");
  userregistation.username.focus();
  return false;  }
else
{checkUser(userregistation.username.value);
}
if(userregistation.password.value!=userregistation.confirmpassword.value)
{alert("两次密码输入不一致！");
  userregistation.password.focus();
  return false;  }
}
-->
</script>
</head>
<body>
<div id=content >
<div id=head><img src="images/banner.jpg"></div>
<div id=navigation><a href="#">首页</a><a href="#">使用教程</a><a href="dybbs/">问题反馈</a><a>建筑电气</a></div>
<div id=left align=center>
<h2 class=denglu>注册新用户</h2>
<form name=userregistation method=post action="" onSubmit="return checkregister();">
输入要注册的用户名：<input type=text name=username id=username></br></br>
输入你的登录  密  码：<input type=password name=password id=password></br></br>
确认你的登录  密  码：<input type=password name=confirmpassword id=password></br>
<label id="label1"></label> </br>
<input type=submit value=提交>&nbsp;&nbsp;<input type=reset value=取消>
</form></br>
<a href=index.asp target=_blank>用户登录</a>
</div>
<div id=right>
<h2 class=denglu>欢迎使用岩土力学实验室实验辅助设计系统</h2>
<p>功能简介：实验辅助设计系统可以进行实验数据处理计算、实验结果分析、实验报告的自动生成。</p>
<p>使用方法：注册本系统账号，创建新工程，创建此工程的实验（含水率、液限、塑限、剪切、固结等实验），<br>输入测量得到的实验数据，系统可以进行自动计算分析，生成实验报告。
<br></p>
</div>

<%
dim username,password,pwdc
username=request.form("username")
password=request.form("password")
pwdc=request.form("confirmpassword")

if password <>pwdc then
response.write "密码不一致"
end if

if username<>"" then
Dim usertaken
Set ObjCmd = Server.CreateObject("ADODB.Command")
ObjCmd.ActiveConnection=Conn
ObjCmd.CommandText= "select username from T_users"
set rs = ObjCmd.Execute

do while Not rs.eof
if username=rs("username") then 
response.write "用户名"&rs("username")&"已经被使用，请使用其他的用户名！"
response.end
nametaken=true
end if
rs.movenext
loop

if nametaken<>true then
set Objrs=Server.CreateObject("adodb.recordset")

Objrs.open "T_users",Conn,2,2
Objrs.Addnew()
Objrs("username")=username
Objrs("password")=password
Objrs.update()
Conn.Close
session("passed")=true
session("username")=username
response.redirect "userinfo.asp"
response.end 
end if
end if
%>

</div>
<div id=foot>
友情连接：<a href="http://jiangong.sqnc.edu.cn" target=_blank>建工学院</a>&nbsp;&nbsp;&nbsp;<a href="http://123.57.18.182/jingpinke/" target=_blank>建筑电气</a>&nbsp;&nbsp;&nbsp<a href=http://123.57.18.182/dybbs/ target=_blank>论坛</a>
</div>

</body>