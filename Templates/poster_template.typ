#import "@preview/tiaoma:0.3.0": barcode
#import "@preview/cetz:0.4.2": canvas, draw

// Document
#set document(title: "Hierarchy-Aware Deep Generative Modeling for Single-Cell Double Perturbation Prediction", author: "Jhonatan Ramos Felix")

// Text
#set par(justify: true)
#set text(font: "Fira Sans", size: 8pt, weight: "light", hyphenate: false)
#set strong(delta: 200)
#set underline(offset: 1em)

// Equations
#set math.equation(numbering: "(1)")

// Headings
#show heading: set text(size: 1em, weight: "medium")
#show heading: set block(above: 1.5em, below: 1em)

// Lists
#set list(tight: false, marker: strong("•"))
#set enum(tight: false)

// Figures
#set figure.caption(separator: [. ])

// Macros
#let grad(x) = $nabla_(#h(-0.25em) #x)$
#let showcase(inset: 1em, body) = {
    rect(fill: rgb("#f0f0f0"), inset: inset, radius: inset, width: 100%, body)
}
#let social(url, logo, body) = {
    link(url, stack(dir: ltr, spacing: 0.5em, image(logo, height: 1.25em), text(size: 1.25em, body)))
}
#let theorem(body) = [
    #counter("theorem").step() *Theorem #context counter("theorem").display().* #body
]

// Page
#set page(paper: "a4", flipped: true, margin: 0.5cm, columns: 3)
#set columns(gutter: 0.5cm)

// Title
#place(
    top,
    float: true,
    clearance: 0.5cm,
    scope: "parent",
    stack(
        dir: ltr,
        spacing: 1fr,
        // Title
        align(
            horizon,
            stack(
                dir: ttb,
                spacing: 1em,
                text(size: 2.0em, weight: "medium", [Hierarchy-Aware Deep Generative Modeling for Single-Cell Double Perturbation Prediction]),
                text(size: 1.25em, [Christal Mangolopa and Jhonatan Ramos Felix]),
            )
        ),
        // Logos
        align(horizon, image("img/uliege_logo.png", width: 8%, height: 0.8cm)),
        // Links
    ),
)

// Body

= Abstract


#showcase([We studied the prediction of unseen double-gene perturbation responses in single-cell adipocyte differentiation. The task requires generating full transcriptomic cell populations, not only mean expression profiles, and evaluating both distributional realism and biological program recovery. We implemented a hierarchy-aware deep generative pipeline combining latent representation learning, compositional perturbation modeling, and state-aware sampling. Our results show that hierarchical latent spaces capture meaningful adipocyte state structure, while realistic generated populations require explicit sampler design beyond accurate latent centers.])


= Problem Statement

#text(weight: "bold")[Adipocytes] exist along differentiation and functional axes, including #text(weight: "bold")[progenitor-like, adipogenic, lipogenic, and thermogenic-like states]. Obesity and metabolic disease involve dysregulation of adipose tissue development, lipid storage, and energy expenditure. #text(weight: "bold")[CRISPR perturbation screens] can identify transcriptional regulators of these states, but experimentally measuring every single-gene and double-gene perturbation is #text(weight: "bold")[expensive] and #text(weight: "bold")[combinatorially infeasible].

#text(weight: "bold")[Goal 1 (Synthetic single-cell generation):] Given an unseen double perturbation $(g_1,g_2)$, the model must generate a set of synthetic single-cell expression profiles $hat(x)_i$, such that the generated distribution approximate the true perturbation-specific distribution $ hat(X)_(g_1, g_2) tilde p(X | g_1, g_2) $

#text(weight: "bold")[Goal 2 (Biological program recovery):] For each perturbation, the model should recover biologically meaningful program shifts by predicting the proportions of cells assigned to each adipocyte program $hat(s)_(g_1, g_2)$ and minimizing the discrepancy with the true program proportions: $ cal(L)_("program") = ||hat(s)_(g_1,g_2) - s_(g_1,g_2)||_1 $




// #colbreak()

= Methods

#[
#set enum(
    numbering: i => rect(
        fill: yellow,
        inset: 0.5em,
        radius: 0.5em,
        text(size:1em, fill: black, strong([#i]))
    )
)
1. #showcase([#text(weight:"bold")[Dataset.]
It contains single-guide and double-guide perturbations targeting a curated #text(weight:"bold")[set of 18 pertubation target genes] with 90k cells in total and 36k genes, including heterotypic pairs, homotypic pairs, Gene+NC perturbations, and controls. The prediction task requires #text(weight:"bold")[100 generated cells for each held-out perturbation], over the provided gene set. Evaluation is performed on the top 500 highly variable genes for transcriptome-wide metrics.])

2. #showcase([#text(weight:"bold")[Metrics:]
$
rho_"Delta"
=
frac(1, |P|)
sum_(p in P)
upright("cor")(
  overline(hat(x))_p - c_p,
  overline(x)_p - c_p
)
$

$
upright("MMD")^2
=
frac(1, |P|)
sum_(p in P)
||
mu_k(X_p)
-
mu_k(hat(X)_p)
||_cal(H)^2
$
Pearson Delta measures direction of perturbation effect and MMD (Maximum Mean Discrepancy) measures similarity of generated and real cell distributions.

])

3. #figure(image("img/poster-2.pdf", width:70%), caption: [Hierarchical variational autoencoder architecture.])

$
cal(L)_"HVAE"
=
lambda_x || x - hat(x) ||_2^2
+
beta_("top") upright("KL")_("top")
+
beta_("bottom") upright("KL")_("bottom")
+
lambda_("prog") upright("CE")(s, hat(s))
$


4. #figure(image("img/methods1.png", width: 100%), caption: [Methodology to generate cells given an unseen perturbation.])


5. #showcase([Following, we used this additive structure as the non-neural reference point and generalized it into a learned latent-space compositional model$ hat(x)_(g_1,g_2) = mu_("double") + (mu_(g_1) - mu_("single")) + (mu_(g_2) - mu_("single")) $ 
$
hat(z)_(g_1,g_2)
=
z_c^0
+
d_(g_1)
+
d_(g_2)
$

])

$
cal(L)_"add"
=
lambda_z||hat(z)_(g_1,g_2)
-
overline(z)_(g_1,g_2)||_2^2
+
lambda_x||D(hat(z)_(g_1,g_2))
-
overline(x)_(g_1,g_2)||_2^2
$
]



= Results


#figure(image("img/UMAP.png", width: 90%), caption: [Real and generated cells projected into a shared UMAP space for selected unseen perturbations.])


#figure(image("img/panel_B_program_state_umap.pdf", width: 90%), caption: [UMAP of the learned HVAE latent space colored by adipocyte program state.])


#figure(image("img/poster_quantitative_bar_chart.pdf"), caption: [Evaluation of the best model for each architecture tested.])

== Conclusion

Hierarchical deep latent models, learned biologically meaningful structure in adipocyte differentiation. However, realistic generation of single-cell populations depended more on sampler design than on latent quality alone, and the best practical end-to-end model was the simpler identity-centered state-aware MFA sampler. The main lesson of the project is that mean prediction, biological representation, and sample realism are related but partially separable objectives, so improving one does not automatically improve the others.


