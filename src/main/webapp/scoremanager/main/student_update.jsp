<%-- 学生登録JSP --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:import url="/common/base.jsp" >
	<c:param name="title">
		得点管理システム
	</c:param>
	
	<c:param name="scripts"></c:param>
	
	<c:param name="content">
		<section>
			<h2 class="h3 mb-3 fw-norma bg-secondary bg-opacity-10 py-2 px-4">学生情報登録</h2>

			<form action="StudentUpdateExecute.action" method="get">
				<div>
					<label class="ent_year">入学年度</label>
					<input type="hidden" name="ent_year" id="ent_year" value="${student.entYear}">
					<div><p>　${student.entYear}</p></div>
				</div>
					
				<div class="mt-2 text-warning">${errors.get("1") }</div>
				<div>
					<label for="no">学生番号</label><br>
					<input type="hidden" name="no" id="no" value="${student.studentNo}">
					<div><p>　${student.studentNo}</p></div>
				</div>
				
				<div class="mt-2 text-warning">${errors.get("2") }</div>
				<div>
					<label for="name">氏名</label>
					<input class="form-control" type="text" name="name" id="name" value="${student.studentName}" required maxlength="30" placeholder="氏名を入力してください" />
					${student.studentName}
				</div>
				
				<div class="mx-auto py-2">
					<label for="class_num">クラス</label>
					<select class="form-select" name="class_num" id="class_num">
						<c:forEach var="num" items="${class_num_set}">
							<option value="${num}"
								<c:if test="${num==student.classNum}">selected</c:if>>
								${num}
							</option>
						</c:forEach>
					</select>
				</div>
				
				<!-- 在学中 -->
				<div class="form-check mb-3">
					<input class="form-check-input" type="checkbox"
						name="is_attend" value="true"
						<c:if test="${student.attend}">checked</c:if>>
					<label class="form-check-label">在学中</label>
				</div>
				
				<div class="mx-auto py-2">
					<button type="submit" class="btn btn-primary" id="create-button" name="end">変更</button>
				</div>
			</form>
			
			<a href="StudentList.action">戻る</a>
		</section>
	</c:param>
</c:import>