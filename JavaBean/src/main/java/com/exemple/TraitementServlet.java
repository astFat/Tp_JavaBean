package com.exemple;

import beans.Etudiant;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.util.Random;

@WebServlet("/TraitementServlet")
public class TraitementServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        Etudiant etudiant = (Etudiant) request.getAttribute("etudiant");

        int note = (int) (Math.random()*20);
        etudiant.setNote(note);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("reponse.jsp");
        dispatcher.forward(request, response);
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }
}