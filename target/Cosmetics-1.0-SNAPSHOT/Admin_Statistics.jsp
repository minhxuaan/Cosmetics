<%-- 
    Document   : Admin_Statistics
    Created on : Apr 18, 2025, 10:02:44 PM
    Author     : Admin
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <title>Statistics</title>
        <style>
            .chart-container {
                width: 70%;
                margin: 40px auto;
            }
            h2 {
                text-align: center;
            }
            select{
                width: 15%;
                padding: 8px;
                border: 1px solid #ddd;
                border-radius: 6px;
                font-size: 14px;
            }
        </style>
    </head>
    
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="chart-container">
            <h2><%= request.getAttribute("title") %></h2>

            <form method="get" action="Sv_AdminStatistics">
                <label for="type">View by:</label>
                <select name="type" id="type" onchange="this.form.submit()">
                    <option value="month" <%= "month".equals(request.getAttribute("selectedType")) ? "selected" : "" %>>Month</option>
                    <option value="year" <%= "year".equals(request.getAttribute("selectedType")) ? "selected" : "" %>>Year</option>
                </select>
            </form>

            <canvas id="revenueChart"></canvas>
        </div>

        <%
            Map<String, Double> revenueMap = (Map<String, Double>) request.getAttribute("revenueMap");
            List<String> labels = new ArrayList<>(revenueMap.keySet());
            List<Double> data = new ArrayList<>(revenueMap.values());

            StringBuilder labelJSON = new StringBuilder("[");
            for (int i = 0; i < labels.size(); i++) {
                labelJSON.append("\"").append(labels.get(i)).append("\"");
                if (i < labels.size() - 1) labelJSON.append(",");
            }
            labelJSON.append("]");

            StringBuilder dataJSON = new StringBuilder("[");
            for (int i = 0; i < data.size(); i++) {
                dataJSON.append(data.get(i));
                if (i < data.size() - 1) dataJSON.append(",");
            }
            dataJSON.append("]");
        %>

        <script>
            const labels = <%= labelJSON.toString() %>;
            const data = <%= dataJSON.toString() %>;

            const ctx = document.getElementById('revenueChart').getContext('2d');
            const chart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Revenue (VND)',
                        data: data,
                        backgroundColor: 'rgba(75, 192, 192, 0.6)',
                        borderColor: 'rgba(75, 192, 192, 1)',
                        borderWidth: 1
                    }]
                },
                options: {
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function(value) {
                                    return value.toLocaleString('vi-VN') + ' VND';
                                }
                            }
                        }
                    }
                }
            });
        </script>
        <%@include file="Admin_footer.jsp" %>
    </body>
</html>
