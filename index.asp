<!--#include file="conn.asp"-->
<head>
<title>岩土力学实验室实验处理助手</title>
<link href="css/index.css" rel="stylesheet" type="text/css" />
<script language="javascript">
<!--
function checklogin()
{if (userlogin.username.value==""){
alert("用户名不能为空！");
userlogin.username.focus();
return false;}
}
function AddFavorite(sURL, sTitle)
{
    try
    {
        window.external.addFavorite(sURL, sTitle);
    }
    catch (e)
    {
        try
        {
            window.sidebar.addPanel(sTitle, sURL, "");
        }
        catch (e)
        {
            alert("加入收藏失败，请使用Ctrl+D进行添加");
        }
    }
}

function SetHome(obj,vrl){
        try{
                obj.style.behavior='url(#default#homepage)';obj.setHomePage(vrl);
        }
        catch(e){
                if(window.netscape) {
                        try {
                                netscape.security.PRivilegeManager.enablePrivilege("UniversalXPConnect"); 
                        } 
                        catch (e) { 
                                alert("此操作被浏览器拒绝！\n请在浏览器地址栏输入'about:config'并回车\n然后将[signed.applets.codebase_principal_support]设置为'true'"); 
                        }
                        var prefs = Components.classes['@mozilla.org/preferences-service;1'].getService(Components.interfaces.nsIPrefBranch);
                        prefs.setCharPref('browser.startup.homepage',vrl);
                 }
        }
}
-->
</script>
</head>
<body>
<div id=content >
<div id=head><img src="images/logo.jpg"><div style= "float:right;"><img src="images/bannerup.jpg"></br>
<iframe frameborder="0" framespacing="0" height="75" hspace="0" id="baiduframe" marginheight="0" marginwidth="0" scrolling="no" src="http://unstat.baidu.com/bdun.bsc?tn=jiexi360_pg&cid=1187809&csid=261&bgcr=ffffff&urlcr=0000ff&ftcr=000000&tbsz=265&sropls=2,1,3,4,7,99,14,17,16,11&insiteurl=jiexi360.cn%3Bwww.17xtm.com&defid=99&kwgp=0" style="" vspace="0" width="600"></iframe>
</div>
</div>
<div id=navigation><a href="http://www.eedu.xyz">首页</a><a href="#">使用教程</a><a href="http://www.eedu.xyz/dybbs/">问题反馈</a><a href="dybbs/">问题反馈</a><a href="Javascript:AddFavorite('http://www.eedu.xyz','土木工程专业学习科研助手')" >加入收藏</a></div>
<div id=left align=center>
<h3 class=denglu>用户登录</h3>
<form name=userlogin method=post action="userlogin.asp" onSubmit="return checklogin();">
用户名：<input type=text name=username id=username></br></br>
密&nbsp;&nbsp;码：<input type=password name=password id=password></br></br>
<input type=submit value=提交>&nbsp;&nbsp;<input type=reset value=取消>&nbsp;&nbsp;<a href=register.asp target="_blank">用户注册</a>
</form>

<hr>
<p><h4>实用工具</h4></p>
<a href="http://www.chsi.com.cn/cet/" target="_blank" >四六级查分</a>&nbsp;
<a href="http://www.chsi.com.cn/xlrz/index.jsp" target="_blank" >学历与成绩认证</a>&nbsp;
<a href="http://www.gfbzb.gov.cn/" target="_blank" >征兵报名</a>&nbsp;</br>
<a href="http://fanyi.baidu.com/" target="_blank" >百度翻译</a>&nbsp;
<a href="http://fanyi.youdao.com/" target="_blank" >有道翻译</a>
 <hr>
<p><h4>公选课《土木工程与生产生活》讲义资料下载</h4></p>
<a href="土木工程概论.ppt" target="_blank" >第一讲 土木工程概论</a>&nbsp;</br>
<a href="机场工程.ppt" target="_blank" >第二讲 机场工程</a>&nbsp;</br>
<a href="桥梁工程.ppt" target="_blank" >第三讲 桥梁工程</a>&nbsp;</br>
</div>
<%
Dim k
k=1
Set Objrs2 = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_link where type='行业网站'"
Objrs2.Open sql,Conn,3,2
%>
<div id=right>
<p><h2>考研资讯网站</h2></p>
<p><table  width=100% >
<tr>
<%
do while not Objrs2.eof
%>
<td><a href="<% =Objrs2("link") %>" target=_blank><% =Objrs2("name") %></a></td>
<%if k mod 5 =0 then '如果i能被5整除，则换行%>
</tr>
<tr>
<%end if%>
<% Objrs2.movenext
  k=k+1 
loop %>
</tr>

</table></p>
<hr>
<%
Dim j
j=1
Set Objrs1 = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_link where type='资源课程'"
Objrs1.Open sql,Conn,3,2
%><p><h2>土木工程专业精品课程</h2></p>
<p><table  width=100% >
<tr>
<%
do while not Objrs1.eof
%>
<td><a href="<% =Objrs1("link") %>" target=_blank><% =Objrs1("name") %></a></td>
<%if j mod 5 =0 then '如果i能被5整除，则换行%>
</tr>
<tr>
<%end if%>
<% Objrs1.movenext
  j=j+1 
loop %>
</tr>

</table></p>

<hr><%
Dim i
i=1
Set Objrs = Server.CreateObject("ADODB.Recordset")
sql= "select * from T_link where type='高等学校'"
Objrs.Open sql,Conn,3,2
%>

<h2>全国高校土木工程学院网站导航</h2>
<table  width=100% >
<tr>
<%
do while not Objrs.eof
%>
<td><a href="<% =Objrs("link") %>" target=_blank><% =Objrs("name") %></a></td>
<%if i mod 4 =0 then '如果i能被5整除，则换行%>
</tr>
<tr>
<%end if%>
<% Objrs.movenext
  i=i+1 
loop %>
</tr>

</table>

</div>

<br><br><br>
<br><br><br>
</div>
<div id=foot>
友情连接：<a href="http://cj.upc.edu.cn" target=_blank>储建学院</a>&nbsp;&nbsp;&nbsp;<a href="http://bbs.upc.edu.cn" target=_blank>翠园站</a>&nbsp;&nbsp;&nbsp;<a href="http://jiangong.sqnc.edu.cn" target=_blank>建工学院</a>&nbsp;&nbsp;&nbsp;<a href="http://123.57.18.182/jingpinke/" target=_blank>建筑电气</a>&nbsp;&nbsp;&nbsp<a href=http://123.57.18.182/dybbs/ target=_blank>论坛</a>
</div>

</body>