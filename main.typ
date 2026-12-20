#import "lib/lib.typ": project, start-appendix

#show: project.with(
    title: "Plan de management",
    subtitle: "LO23 - Gestion de projet informatique",
    authors: (
        "Victoire Antoine", 
        "Florian Goutard",
        "Romain Tesseyre",
        "Eliott Thomann",
        "Eloïse Bonnet",
        "Lucas Dompnier",
        "Rayan Barreddine",
        "Myriam Remila",
        "Jeanne Collet",
        "Corentin Kerampran",
    ),
    // jury: ( "Pr. John Smith", "Pr. Jane Doe" ),
    semester: "A26",
    footer-text: "LO23 - Plan de management", // Text used in left side of the footer
    cover-image: image("assets/utube.svg", width: 75%),
    // header: [ Université de Technologie de Compiègne ],
    // defense-date: "September 10th, 2025", // OPTIONAL: Needs the jury list to be displayed for the defense date to be added

    lang: "fr",  // optional, default is "fr"
    features: ("header-chapter-name"), // All features are optional and not activated by default. Include the desire features.
    accent-color: rgb(251, 223, 75), // OPTIONAL: Change the default accent color of the document
)

#import "@preview/glossarium:0.5.9": gls, glspl, make-glossary, print-glossary, register-glossary
#import "abbreviations.typ": abbreviations-entry-list
#import "glossary.typ": glossary-entry-list
#register-glossary(abbreviations-entry-list)
#register-glossary(glossary-entry-list)
#show: make-glossary

#include "chapters/01_introduction.typ"
#include "chapters/02_organisation.typ"
#include "chapters/03_deroulement.typ"
#include "chapters/04_qualite.typ"
#include "chapters/05_inge_soutenable.typ"
// #include "chapters/06_autonotation.typ" // fiches rendues séparément
#include "chapters/07_bilan.typ"

#bibliography("bibliography.bib")

//#show: start-appendix

//#include "chapters/11_annexe1.typ"
