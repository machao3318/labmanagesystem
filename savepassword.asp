<!--#include file="conn.asp"-->
<%
dim originalpwd,newpwd,confirmpwd
originalpwd=request.form("originalpwd")
newpwd=request.form("newpwd")
confirmpwd=request.form("confirmpwd")


if newpwd <> confirmpwd then
Response.Write("<script languge='javascript'>alert('两次输入的密码不一致');</script>")
end if
strwhere="where username='" & session("username") & "' and password='" & originalpwd & "'" 
Set rs = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_users "&strwhere
rs.Open sql,Conn,1,3 
 if rs.recordcount=1 then  
    set changers=server.createobject("adodb.recordset")  
    strchangesql="Update T_users Set [password] ='" & newpwd & "' " & strwhere  
    changers.open strchangesql,Conn,2,2  
    set changers=nothing  
    response.redirect "usercenter.asp" 
 else  
    response.write "密码输入错误，无法修改密码" 
 end if  
 rs.close  
 set rs=nothing  


%>