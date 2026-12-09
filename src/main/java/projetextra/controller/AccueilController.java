package projetextra.controller;

import annotation.Annotation;
import annotation.UrlAnnotation;
import model.ModelAndView;
import model.Session;

@Annotation
public class AccueilController {

    @UrlAnnotation("/accueil")
    public ModelAndView accueil(Session session) {
        ModelAndView mav = new ModelAndView("patient/accueil");

        mav.set("utilisateur", session.getAttribute("utilisateur"));
        mav.set("patient", session.getAttribute("patient"));
        return mav;
    }
}
