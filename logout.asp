<%
if session("passed")=true then 
session("passed")=false
 
response.redirect "index.asp" 
response.end
end if
%>