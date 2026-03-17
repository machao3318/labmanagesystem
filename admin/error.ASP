<%@ Language=VBScript %>
<html>

<head>
<meta HTTP-EQUIV="Content-Type" content="text/html; charset=gb2312">
<title>新闻专题管理</title>
<link rel="stylesheet" href="../common.css">
<style type="text/css">
<!--
.style2 {color: #003366}
.style3 {font-family: Geneva, Arial, Helvetica, sans-serif}
.style4 {color: #FF0000}
-->
</style>
</head>

<body>
<div align="center"><center>

<table border="0" cellspacing="0" width="100%" cellpadding="0" height="100%">
  <tr>
    <td width="100%" align="center">　<form method="POST" action="chklogin.asp" name="frmLogin">
      <table border="0" cellpadding="0" cellspacing="0" width="35%">
        <tr bgcolor="#FFFFFF">
          <td colspan="2" nowrap><div align="center" class="style3"><span class="style4">密码错误</span><br>
            <span class="smallFont style2">请输入您的密码</span>            <br>
            <br>
          </div></td>
        </tr>
        <tr bgcolor="#FFFFFF">
          <td width="100%" colspan="2" nowrap><div align="center"><center>
          <p align="center"><strong><span
          class="smallFont"><font color="#000080"> <img src="../IMAGES/Xbutton14.jpg" width="128" height="128"><br>
          </font><font color="#008080">&nbsp;&nbsp; <br>
          </font></span></strong></td>
        </tr>
        <tr>
          <td colspan="2" align="right" valign="middle" nowrap bgcolor="#FFFFFF" class="smallFont style2"><div align="center">
              <input type="password" name="password" size="20" class="smallInput">
              <input type="submit" value="确定" name="cmdOk" class="buttonface">
          </div></td>
          </tr>
        <tr>
          <td width="100%" align="right"></td>
          <td width="73%"></td>
        </tr>
        <tr>
          <td colspan="2" align="right"><br>            
            <br> </td>
          </tr>
      </table>
    </form>
    </td>
  </tr>
</table>
</center></div>
<script type="" language="JavaScript">
	document.frmLogin.password.focus()
</script>
</body>
</html>
