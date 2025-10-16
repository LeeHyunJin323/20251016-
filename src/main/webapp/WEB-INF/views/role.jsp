<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
	request.setCharacterEncoding("UTF-8");
%>
<html>
<head>
    <title>전체 회원</title>
</head>
<body>
    <h2>전체 회원</h2>

    <table border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>회원 ID</th>
                <th>닉네임</th>
                <th>이름</th>
                <th>이메일</th>
                <th>전화번호</th>
                <th>생년월일</th>
                <th>성별</th>
                <th>회원 삭제</th>
            </tr>
        </thead>
        <tbody>
           <c:forEach var="user" items="${userData}">
                <tr>
                    <td>${user.member_Id}</td>
                  <td>  ${user.nickname}
                  </td>
                    <td>  ${user.name}
                  </td>
                  <td>  
                  ${user.email}
                  </td>
                  <td>  
                  ${user.phone_number}
                  </td>
                  <td>  
                  ${user.birthDate}
             
             <td>
             
                        <c:choose>
                            <c:when test="${user.gender == 1}">남성</c:when>
                            <c:when test="${user.gender == 2}">여성</c:when>
                            
                        </c:choose>
                    </td>
              

                              <td>
                        <form action="delete2" method="post" style="margin:0;">
                            <input type="hidden" name="member_Id" value="${user.member_Id}" />
                            <input type="submit" value="삭제" onclick="return confirm('정말 삭제하시겠습니까?');" />
                  
                        </form>
                    </td>
		</c:forEach>
		
			
                </tr>
            
        </tbody>
       
    </table>
</body>
</html>