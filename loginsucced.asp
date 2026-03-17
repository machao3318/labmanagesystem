<%
if session("passed")=true then %>
welcome &nbsp;&nbsp;
<% response.write session("username") %>&nbsp;&nbsp;<a href=logout.asp>退出系统</a>
<div align=center>
<table>
<caption fontsize=32>塑限液限联合测定数据处理</caption>
<form action="yesuxian.asp" method="post" name="yexian">
<tr><td>试样一含水量：</td><td><input type="text" name="wv1"></td>
<td>锥尖入土深度：</td><td><input type="text" name="dep1"></td></tr>
<tr><td>试样二含水量：</td><td><input type="text" name="wv2"></td>
<td>锥尖入土深度：</td><td><input type="text" name="dep2"></td></tr>
<tr><td>试样三含水量：</td><td><input type="text" name="wv3"></td>
<td>锥尖入土深度：</td><td><input type="text" name="dep3"></td></tr>
<tr><td><input type="submit" value="提交"></td></tr>
</form>
</table>
<input type=button value=绘制坐标系 onclick="drawcoordinate('canvas')"></br>
<input type=button value=绘制曲线 onclick="javascript:draw('canvas')"></br>
<input type="button" value="计算液限"><label>液限值</label></br>
<input type="button" value="计算液性指数"><label>液性指数</label></br>
</div>
<div align=center>
<input type=button value=绘图 onclick="drawcoordinate('canvas')"></br>
<canvas id="canvas" width="600" height="600">浏览器不支持canvas</canvas>
</div>
<% else 
response.redirect "index.asp" 
response.end
end if
%>