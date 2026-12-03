package iavo.main.controller;

import iavo.main.model.Patient;
import iavo.main.model.User;

import iavo.main.service.PatientService;
import src.MyRequest;
import src.MyResponse;
import java.util.LinkedHashMap;
import java.util.Map;
import src.MySession;
import src.annotation.Controller;
import src.annotation.GetMapping;
import src.annotation.UrlApi;

/** Informations minimales accessibles aux utilisateurs autorises. */
@Controller
public class PatientPublicController {
    private final PatientService patients = new PatientService();

    @GetMapping("/api/patient")
    @UrlApi
    public Map<String, Object> patient(MyRequest request, MyResponse response) throws Exception {
        response.setHeader("Cache-Control", "no-store");
        response.setHeader("X-Content-Type-Options", "nosniff");
        String id = request.getParameter("id");
        Map<String, Object> result = new LinkedHashMap<>();
        if (id == null || !id.matches("(?:[0-9]{1,36}|[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12})")) {
            response.setStatus(400);
            result.put("erreur", "Identifiant patient invalide.");
            return result;
        }

        MySession session = request.getSession();
        User user = (User) session.get("user");
        if (user == null) {
            response.setStatus(401);
            result.put("erreur", "Connectez-vous pour consulter ce patient.");
            return result;
        }
        if (!"MEDECIN".equals(user.role) && !("PATIENT".equals(user.role) && id.equals(user.patientId))) {
            response.setStatus(403);
            result.put("erreur", "Accès non autorisé à ce patient.");
            return result;
        }
        Patient patient = patients.get(id);
        if (patient == null) {
            response.setStatus(404);
            result.put("erreur", "Patient introuvable.");
            return result;
        }
        result.put("id", patient.id);
        result.put("nom", patient.nom);
        result.put("prenom", patient.prenom);
        result.put("date de naissance", patient.naissance);
        result.put("genre", patient.genre);
        result.put("adresse", patient.adresse);
        result.put("telephone", patient.telephone);

        return result;
    }
}

