package projetextra.controller;
import java.sql.SQLException;

import annotation.Annotation;
import annotation.UrlAnnotation;
import model.ModelAndView;
import model.Session;
import projetextra.dao.SexeDao;
import projetextra.model.Patient;

@Annotation
public class FicheController {

    private final SexeDao sexeDao = new SexeDao();

    @UrlAnnotation("/fiche")
    public ModelAndView fiche(Session session) throws SQLException {
        ModelAndView mav = new ModelAndView("patient/fiche");
        Patient patient = (Patient) session.getAttribute("patient");

        mav.set("utilisateur", session.getAttribute("utilisateur"));
        mav.set("patient", patient);

        if (patient != null) {
            mav.set("sexe", sexeDao.getById(patient.getSexeId()));
        }
        return mav;
    }
}
