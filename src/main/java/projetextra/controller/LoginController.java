package projetextra.controller;
import java.sql.Date;
import java.sql.SQLException;

import annotation.Annotation;
import annotation.Param;
import annotation.UrlAnnotation;
import model.HTTPmethode;
import model.ModelAndView;
import model.Session;
import projetextra.dao.RoleDao;
import projetextra.dao.SexeDao;
import projetextra.model.Utilisateur;
import projetextra.service.LoginService;

@Annotation
public class LoginController {

    // @UrlAnnotation("/hello")
    // public String hello() {
    //     return "Bonjourrr";
    // }

    private final SexeDao sexeDao = new SexeDao();
    private final RoleDao roleDao = new RoleDao();

    private final LoginService loginService = new LoginService();

    @UrlAnnotation(value = "/signin/save", httpmethode = HTTPmethode.POST)
    public ModelAndView connexion(@Param("utilisateur.email") String email, @Param("utilisateur.mdp") String mdp, Session session) throws SQLException {
        ModelAndView mav = new ModelAndView("patient/accueil");
        ModelAndView mav2 = new ModelAndView("signin");
        Utilisateur resultatConnexion = loginService.connexion(email, mdp);

        if (resultatConnexion != null) {
            session.setAttribute("role", roleDao.getById(resultatConnexion.getRoleId()));
            session.setAttribute("utilisateur", resultatConnexion);
            mav.set("utilisateur", resultatConnexion);
            return mav;
        } else {
            mav2.set("message", "Mot de passe incorrect ou cette compte n'existe pas, veuillez réessayer!");
            return mav2;
        }
    }

    @UrlAnnotation("/signin/form")
    public ModelAndView signin() {
        ModelAndView mav = new ModelAndView("signin");
        return mav;
    }

    @UrlAnnotation(value = "/signup/save", httpmethode = HTTPmethode.POST)
    public ModelAndView inscription(@Param("patient.nom") String nom, @Param("patient.prenom") String prenom, @Param("patient.sexe.id") int sexeId, @Param("patient.dateDeNaissance") Date dateDeNaissance, @Param("patient.utilisateur.email") String email, @Param("patient.role.id") int roleId, @Param("patient.utilisateur.mdp") String mdp, Session session) throws SQLException {
        ModelAndView mav = new ModelAndView("patient/accueil");
        ModelAndView mav2 = new ModelAndView("signup");
        Utilisateur resultatInscritpion = loginService.inscription(nom, prenom, sexeId, dateDeNaissance, email, roleId, mdp);

        if (resultatInscritpion != null) {
            session.setAttribute("role", roleDao.getById(roleId));
            session.setAttribute("utilisateur", resultatInscritpion);
            mav.set("utilisateur", resultatInscritpion);
            return mav;
        } else {
            mav2.set("sexes", sexeDao.getAll());
            mav2.set("roles", roleDao.getAllWithoutPublic());
            mav2.set("message", "Cette compte existe deja, veuillez réessayer!");
            return mav2;
        }
    }

    @UrlAnnotation("/anonyme")
    public ModelAndView anonyme(Session session) throws SQLException {
        ModelAndView mav = new ModelAndView("patient/accueil");
        session.setAttribute("role", roleDao.getById(1));
        mav.set("utilisateur", new Utilisateur(0, null, 1));
        return mav;
    }

    @UrlAnnotation("/signup/form")
    public ModelAndView signup() throws SQLException {
        ModelAndView mav = new ModelAndView("signup");
        mav.set("sexes" , sexeDao.getAll());
        mav.set("roles" , roleDao.getAllWithoutPublic());
        return mav;
    }
}