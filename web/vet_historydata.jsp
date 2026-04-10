<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
    // Example model class (Replace with DB data)
    class History {
        int id;
        String animalName;
        String ownerName;
        String date;
        String diagnosis;
        String treatment;
        String reportFile;

        History(int id, String a, String o, String d, String dg, String t, String f) {
            this.id=id; this.animalName=a; this.ownerName=o;
            this.date=d; this.diagnosis=dg; this.treatment=t; this.reportFile=f;
        }
    }

    List<History> historyList = new ArrayList<>();
    historyList.add(new History(1,"Cow","Ramesh","2025-01-05","Fever","Antibiotics","cow_report1.pdf"));
    historyList.add(new History(2,"Goat","Amit","2025-01-06","Infection","Injection Course","goat_report1.pdf"));
    historyList.add(new History(3,"Dog","Citizen Rahul","2025-01-07","Allergy","Anti-Allergy","dog_report.pdf"));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vet History Records - Smart Animal Husbandry</title>
    <link rel="stylesheet" href="CSS/vet_historydata.css">
</head>
<body>

<header>
    <h1>📜 Treatment & Visit History</h1>
</header>

<main>

    <table class="history-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Animal</th>
                <th>Owner</th>
                <th>Date</th>
                <th>Diagnosis</th>
                <th>Treatment</th>
                <th>Report</th>
            </tr>
        </thead>

        <tbody>
        <% for(History h : historyList) { %>
            <tr>
                <td><%= h.id %></td>
                <td><%= h.animalName %></td>
                <td><%= h.ownerName %></td>
                <td><%= h.date %></td>
                <td><%= h.diagnosis %></td>
                <td><%= h.treatment %></td>

                <td>
                    <a href="Reports/<%= h.reportFile %>" class="view-btn" target="_blank">
                        View
                    </a>
                    <a href="Reports/<%= h.reportFile %>" download class="download-btn">
                        Download
                    </a>
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>

</main>

</body>
</html>
