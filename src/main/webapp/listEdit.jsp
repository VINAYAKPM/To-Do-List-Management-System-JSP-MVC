<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Todo</title>
    <style>
        /* Basic styling for the layout */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f4f4; /* Light background for the main area */
        }
        .header {
            background-color: #ff5733; /* The bright orange/red color */
            color: white;
            padding: 10px 20px;
            display: flex;
            justify-content: flex-end; /* Pushes the Logout to the right */
            align-items: center;
        }
        .header a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }
        .container {
            max-width: 600px;
            margin: 40px auto; /* Centers the content block */
            background-color: white;
            padding: 30px;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1); /* Subtle shadow for the container */
        }
        h2 {
            font-size: 24px;
            margin-top: 0;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-group input[type="text"], 
        .form-group select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box; /* Ensures padding doesn't increase total width */
        }
        /* Specific styling for the Save button */
        .save-button {
            background-color: #3cb371; /* A nice green color */
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
    </style>
</head>
<body>

    <div class="header">
        <a href="index.jsp">Logout</a>
    </div>

    <div class="container">
        <h2>Edit Todo</h2>
        
       <form action="listEditAction.jsp" method="post">
    <!-- Hidden field for ID -->
	<input type="hidden" name="id" value="<%= request.getParameter("id") %>">

    <div class="form-group">
        <label for="todoTitle">Todo Title</label>
        <input type="text" id="todoTitle" name="title" value="<%= request.getParameter("title") %>">
    </div>

    <div class="form-group">
        <label for="todoDescription">Todo Description</label>
        <input type="text" id="todoDescription" name="description" value="<%= request.getParameter("description") %>">
    </div>

    <div class="form-group">
        <label for="todoStatus">Todo Status</label>
        <select id="todoStatus" name="status">
            <option value="In Progress">In Progress</option>
            <option value="Pending">Pending</option>
            <option value="Completed">Completed</option>
        </select>
    </div>

    <div class="form-group">
        <label for="targetDate">Todo Target Date</label>
        <input type="text" id="targetDate" name="date" value="<%= request.getParameter("date") %>" placeholder="yyyy-mm-dd">
    </div>

    <button type="submit" class="save-button">Save</button>
</form>
    </div>

</body>
</html>