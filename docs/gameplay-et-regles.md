# NovaTeur : gameplay et règles du jeu

**Document de référence** du jeu pédagogique NovaTeur, dans ses deux versions : le **jeu vidéo** (navigateur, 3D) et le **jeu de plateau** (version physique). Il décrit l'intention, les boucles de jeu, toutes les règles, chaque mission, les indicateurs (KPI) et leur calcul.

Sommaire :

1. [Fiche d'identité](#1-fiche-didentité)
2. [Intention pédagogique](#2-intention-pédagogique)
3. [L'univers du jeu](#3-lunivers-du-jeu)
4. [Les boucles de jeu](#4-les-boucles-de-jeu)
5. [Jeu vidéo : règles communes](#5-jeu-vidéo--règles-communes)
6. [Jeu vidéo : les cinq missions en détail](#6-jeu-vidéo--les-cinq-missions-en-détail)
7. [Tableau des KPI](#7-tableau-des-kpi)
8. [Jeu de plateau : règles complètes](#8-jeu-de-plateau--règles-complètes)
9. [Exemple de partie commentée (plateau)](#9-exemple-de-partie-commentée-plateau)
10. [Cas particuliers et arbitrage (plateau)](#10-cas-particuliers-et-arbitrage-plateau)
11. [Correspondance jeu vidéo ↔ jeu de plateau](#11-correspondance-jeu-vidéo--jeu-de-plateau)
12. [Débriefing et évaluation](#12-débriefing-et-évaluation)
13. [Glossaire](#13-glossaire)

---

## 1. Fiche d'identité

| | Jeu vidéo | Jeu de plateau |
|---|---|---|
| **Format** | Simulation 3D dans le navigateur, sans installation, hors ligne possible | Plateau, cartes et jetons à imprimer |
| **Joueurs** | 1 joueur (ou un binôme joueur + observateur) | 2 à 5 équipes de 1 à 4 personnes, plus 1 animateur |
| **Durée** | 20 à 30 min par mission, 5 missions | 45 à 60 min pour tout le tunnel, puis 15 min de débriefing |
| **Langues** | Français et anglais | Français |
| **Public** | Étudiants en commerce (BTS NDRC, bachelor, master), commerciaux débutants, toute équipe à sensibiliser à la performance commerciale | |
| **Où jouer** | https://funnelia-tau.vercel.app (Vercel) · https://phacquetrimbert-oss.github.io/funnelia/ (GitHub Pages) · ou `index.html` en double-clic | [plateau/novateur-plateau.pdf](../plateau/novateur-plateau.pdf) |

**Le pitch.** Vous êtes commercial chez Novaborne, éditeur d'un logiciel de gestion commerciale pour les PME. Votre métier : faire passer des contacts d'une étape à l'autre du tunnel de conversion, sans jamais forcer la vente.

**Inconnu → Prospect → Lead → Opportunité → Client → Client fidèle**

---

## 2. Intention pédagogique

### Le message central

> **Chaque phase du tunnel compte, et elles dépendent les unes des autres : ce qu'on rate en amont se paie en aval. Et forcer une vente détruit la valeur client.**

### Ce que le joueur doit retenir

| Phase | Ce qu'il apprend | Notions |
|---|---|---|
| Prospection | Qualifier un contact à son badge avant d'investir son temps, adapter son argument, obtenir une prochaine étape datée | Cible idéale (ICP), part des échanges dans la cible, RGPD, accroche ouverte, argumentation par fonction |
| Captation | Arbitrer volume contre qualité, nourrir chaque prospect selon sa maturité, rappeler vite ceux qui sont prêts | Formulaire, appel à l'action, signaux de comportement, délai de rappel (SLA), taux de conversion, coût par lead |
| Qualification | Questionner avant de montrer, qualifier honnêtement, faire une démonstration ciblée | SPIN, BANT, scoring, lead sérieux (SQL), nurturing |
| Closing | Dimensionner au juste besoin, traiter les objections, ne concéder que contre une contrepartie, relancer | Offre, SONCAS, délégation de remise, contrepartie, cycle de vente, CPA, panier moyen |
| Fidélisation | Entretenir la santé des comptes, préparer les renouvellements, mesurer la satisfaction sans biais | Santé client, QBR, churn, NPS, NRR, CLV, recommandation |
| Transversal | Éthique et conformité, collaboration avec l'équipe, pilotage par les indicateurs | Confidentialité, loyauté, réseau interne, KPI |

### Trois principes de conception

1. **Chaque règle du jeu traduit une règle du métier.** Rien n'est arbitraire : une remise au-delà de 10 % demande l'accord du manager parce que c'est le cas dans une vraie entreprise.
2. **Trois niveaux de retour, pas deux.** Une maladresse (« à revoir ») n'est pas une faute professionnelle (« erreur »). Le joueur apprend la nuance.
3. **Le court terme se paie.** Les « freins à la conversion » (pression, fausse urgence, remise forcée) coûtent plus cher qu'une simple erreur, parce qu'ils détruisent la confiance et la valeur client sur la durée.

---

## 3. L'univers du jeu

### L'entreprise

**Novaborne** (fictive) édite **Novaborne One**, un logiciel de gestion commerciale pour les PME de 20 à 250 salariés : CRM, devis, relances, facturation. Elle occupe un immeuble de trois niveaux sur l'esplanade de La Défense (accueil et forum au rez-de-chaussée, plateau commercial et salons clients au R+1, direction au R+2).

### L'offre (catalogue du jeu)

| Offre | Prix | Mise en service | Utilisateurs | Pour qui |
|---|---|---|---|---|
| Essentiel | 29 € / utilisateur / mois | 990 € | jusqu'à 10 | Petites équipes commerciales |
| Business | 59 € / utilisateur / mois | 2 900 € | jusqu'à 150 | PME qui relient vente, facturation et comptabilité |
| Enterprise | 89 € / utilisateur / mois | 7 900 € | illimité | ETI et groupes multisites (SSO, API, CSM dédié, SLA 99,9 %) |

| Engagement | Effet |
|---|---|
| Mensuel | Sans engagement, prix +20 % |
| Annuel | Prix catalogue |
| 3 ans | Contrepartie possible à une remise |

| Option | Prix |
|---|---|
| Reprise des données historiques | 1 800 € |
| Formation complémentaire sur site | 1 200 € |
| Support premium 7j/7 | +15 % de l'abonnement annuel |

**Délégation de remise** : jusqu'à **10 %** en autonomie ; de 10 à **20 %** avec l'accord de Sandrine Morel, la directrice commerciale, et contre une contrepartie ; au-delà, jamais.

### L'équipe (personnages non joueurs)

| Personnage | Rôle dans le jeu |
|---|---|
| Sandrine Morel, directrice commerciale | Confie les missions, valide les remises au-delà de 10 % |
| Léa Chevalier, responsable marketing | Aide à lire les signaux des leads (mission 2) |
| Yanis Haddad, ingénieur avant-vente | Aide à préparer les démonstrations (mission 3) |
| Inès Laurent, Customer Success Manager | Épaule sur les sujets techniques (mission bonus) |
| Sept autres commerciaux | Comparés au joueur dans le tableau de bord d'équipe |

Toutes les entreprises, personnes et données du jeu sont **inventées**.

---

## 4. Les boucles de jeu

Trois boucles s'emboîtent, de la seconde à la séance.

| Boucle | Durée | Ce que fait le joueur | Ce qu'il reçoit |
|---|---|---|---|
| **Action** | quelques secondes | Lit un badge, une fiche CRM ou un signal non verbal ; choisit une réponse parmi 3 ou 4 ; règle un budget ou une offre | Un retour immédiat : ✓, « à revoir » ou erreur ; la jauge de confiance du client ; le mini-tunnel de la mission ; le temps qui passe ; l'étape de quête suivante quand la précédente est accomplie |
| **Mission** | une séance (20 à 30 min) | Accomplit la quête principale (des étapes qui se débloquent l'une après l'autre jusqu'à l'objectif chiffré) dans un temps simulé | Un bilan : score sur 100, étoiles, KPI réels de l'étape, compétences mobilisées, journal des décisions, « à retenir » |
| **Progression** | plusieurs séances | Enchaîne les 4 étapes et la mission bonus, en profil terrain ou sédentaire, en exigence standard ou confirmé | Sa position dans le tunnel (0 à 100), la durée de vie projetée de ses clients (CLV), des badges, un classement, un certificat |

**Le cycle d'une mission** : Accueil → Mission, lancée directement dans la scène 3D (la directrice commerciale confie l'objectif, le journal de quêtes guide ; observer → agir → retour) → Bilan → (mission réussie : étape suivante, automatiquement) ou Accueil. Pas d'écran de briefing : la touche **B** affiche à tout moment les objectifs, consignes et critères.

---

## 5. Jeu vidéo : règles communes

### 5.1 Avant de jouer : le profil

| Réglage | Choix | Effet |
|---|---|---|
| **Profil** | Terrain | Rendez-vous en face à face dans les salons clients : accès au non-verbal, démonstration jusqu'à 4 modules, mais chaque rendez-vous présentiel prend du temps et augmente le coût d'acquisition |
| | Sédentaire | Tout se fait depuis le poste (téléphone, visio) : portefeuille plus large (un lead, un client de plus), démonstration limitée à 3 modules, signaux plus discrets |
| **Exigence** | Standard | Objectifs de référence |
| | Confirmé | Objectifs plus élevés, moins de temps ou de budget (voir chaque mission) |
| **Portefeuille** | 50 clients par défaut | Sert à calculer une CLV parlante ; un commercial en poste peut saisir son vrai chiffre |
| **Parcours enchaîné** | Coché ou non | Chaque mission hérite du résultat de la précédente (voir 5.9) |

### 5.2 Se déplacer et agir

| Action | Clavier | Souris / tactile |
|---|---|---|
| Se déplacer | Flèches ↑ ↓ ← → (ou Z Q S D, W A S D) | Manette à l'écran sur tablette |
| Regarder | Souris (cliquer dans la scène) | Glisser |
| Interagir (parler, agir) | Entrée (ou E, Espace) | Cliquer |
| Choisir une réponse | Touches 1 à 9 | Cliquer |
| Ouvrir le CRM | Tab | Bouton CRM |
| Objectifs de la mission | B | Bouton du menu |
| Tableau de bord · équipe · guide · plan · aide | K · O · G · P · H | Boutons du menu |
| Accélérer le temps (×3) · couper le son | F · M | Bouton » |
| Pause et menu | Échap | Bouton ☰ |

### 5.3 Le temps simulé

Chaque mission se déroule dans un temps simulé : une journée de salon, quatre jours de leads entrants, trois jours de qualification, huit jours ouvrés de closing, un trimestre de fidélisation. Le temps **avance** quand le joueur se déplace et à chaque action (un appel, un rendez-vous coûtent des minutes) ; il **s'arrête** pendant les dialogues et les fenêtres. Le joueur peut l'accélérer (×3). À la fin du temps, la mission se termine et le bilan s'affiche.

### 5.4 Les dialogues et les trois niveaux de retour

Chaque échange propose 3 ou 4 réponses, **mélangées à chaque fois** : la bonne réponse n'est jamais au même endroit, il faut lire.

| Retour | Sens | Effet sur la mission | Effet sur le tunnel du joueur |
|---|---|---|---|
| **✓ Bonne pratique** | Ce qu'un bon commercial fait | Le contact avance, la confiance monte | +1 à +2 |
| **« À revoir »** | Un manque, pas une faute (ex. : carte de visite sans prochaine étape) | Le contact stagne | 0 |
| **Erreur** | Une faute professionnelle (RGPD, mensonge, remise hors délégation…) | Compteur d'erreurs +1 | −2 |
| **Frein à la conversion** | Pression, fausse urgence, remise forcée, sur-vente, vente prématurée | Compteur d'erreurs +1 et le contact se ferme | −6 |

Chaque retour porte une icône ou un mot, jamais la couleur seule.

**Pop-up de confiance.** Après chaque réponse, une pop-up affiche l'évolution de la confiance de l'interlocuteur pendant 2,6 secondes, sans bloquer le jeu. Si le dialogue continue avec la même personne, l'écart est chiffré (▲ +10 pour une accroche ouverte, ▲ +25 pour un argument adapté à sa fonction, ▼ −15 pour un argument décalé…), avec la jauge et la nouvelle valeur sur 100. Si la réponse clôt l'échange, la pop-up donne le sens de l'évolution d'après le retour obtenu : en hausse (bonne pratique), en baisse (à revoir ou concession), en forte baisse (erreur). Le dernier retour du journal en donne la raison. Une réponse sans effet (« Continuer ») n'affiche rien.

### 5.5 Cinq erreurs au maximum

À la **5e erreur**, la mission s'arrête immédiatement (statut « Interrompue »). Le joueur lit le journal de mission et recommence. L'éthique et la conformité ne se négocient pas.

### 5.6 Les aides

| Aide | Coût |
|---|---|
| Le **guide du commercial** (touche G) : méthodes, définitions, rappels | Gratuit |
| **Parler aux collègues** (repères généraux) : fait monter le réseau interne (0 à 100) | Gratuit |
| **Coup de pouce ciblé** d'un collègue (Léa, Yanis, Inès…) sur la situation en cours | **−3 points** au score par aide |

Préparer avant d'agir est gratuit ; demander qu'on fasse le travail à sa place coûte.

### 5.7 Les imprévus

**Deux imprévus** surviennent dans chaque mission : une situation hors script, souvent éthique. Plusieurs réponses peuvent être justes, d'autres sont des pièges courants. Les dix imprévus du jeu :

| Mission | Imprévu | Bonne(s) réponse(s) | Piège (erreur) |
|---|---|---|---|
| Prospection | Une journaliste demande votre nombre de clients et votre chiffre d'affaires régional | Donner l'information publique (plus de 1 200 PME clientes) et l'orienter vers le marketing | Estimer le chiffre d'affaires, citer vos plus gros clients et leurs montants |
| Prospection | Un post LinkedIn fait beaucoup de clics, mais 85 % des visiteurs repartent sans rien lire | Vérifier que la page d'arrivée tient la promesse du post ; analyser qui repart avant de décider | Doubler le budget ou arrêter LinkedIn (à revoir) |
| Captation | Un lead exige un essai gratuit de trois mois | Lui demander ce qu'il veut vérifier ; proposer un essai encadré de 14 jours avec objectifs | Ouvrir un compte de trois mois et « régulariser ensuite » |
| Captation | Les commerciaux ne peuvent rappeler que quelques leads : lesquels prioriser ? | Les demandes de démonstration et les visiteurs réguliers de la page Tarifs | Les plus grandes entreprises, ou l'ordre d'arrivée (à revoir) |
| Qualification | « Donnez-moi juste votre prix » | Donner la fourchette publique (29 à 89 €), puis demander ce qu'il veut comparer | Annoncer 15 % de remise pour signer ce mois-ci |
| Qualification | Le client veut voir sept modules en 45 minutes | Prioriser avec lui deux ou trois sujets ; proposer deux temps | Tout montrer en accéléré (à revoir) |
| Closing | Les achats imposent 25 % de remise à tout nouveau fournisseur | Comprendre leurs critères et défendre la valeur ; proposer des contreparties sans toucher au prix | Accepter ; contourner les achats |
| Closing | Le client veut pouvoir résilier à tout moment, sans préavis | Comprendre la crainte, proposer une réversibilité encadrée ; faire valider par la directrice et le juridique | Accepter par écrit pour ne pas bloquer la signature |
| Fidélisation | Un client publie un avis négatif (« support lent ») | Le contacter, régler le problème, puis répondre publiquement de façon factuelle | Faire publier de faux avis positifs ; accuser le client en public |
| Fidélisation | La DAF d'un client veut supprimer 30 % des licences en cours de contrat | Analyser l'usage réel, proposer un plan d'adoption ou un ajustement au renouvellement | Accepter tout de suite, ou refuser toute discussion (à revoir) |

### 5.8 Le tunnel du joueur et la CLV

En plus de la mission, le joueur a **sa propre progression dans le tunnel**, de 0 à 100 (départ : 8). Elle traduit la qualité de sa façon de vendre :

| Étape | Seuil | Ce qu'elle dit du joueur |
|---|---|---|
| 1 · Prospect | 0 | Vos contacts écoutent mais n'avancent pas : trop de pression, pas assez d'écoute |
| 2 · Lead | 25 | Vous suscitez de l'intérêt, mais la qualification reste fragile |
| 3 · Opportunité | 50 | Vous qualifiez honnêtement et dimensionnez au juste besoin |
| 4 · Client | 75 | Vos clients restent : fidélité, développement, recommandations |

Cette progression fixe la **durée de vie projetée** de ses clients et donc leur **valeur (CLV)** :

- durée de vie = 1 + (progression ÷ 100) × 5 ans (de 1 an à 6 ans) ;
- CLV d'un client type = ARR moyen × marge brute (80 %) × durée de vie.

**Leçon** : forcer une vente fait signer aujourd'hui, mais réduit la durée de vie de tous les clients.

### 5.9 Le parcours enchaîné (option)

Coché dans le profil, il relie les missions : chaque mission hérite du **dernier résultat** de l'étape précédente, pour le même profil et la même exigence. Un message au début de la mission annonce l'effet.

| Mission | Étape précédente ratée | Étape précédente réussie avec 2 ou 3 étoiles |
|---|---|---|
| 2. Captation | 2 prospects entrants de moins | 2 de plus, dont une demande de démonstration |
| 3. Qualification | Un lead sérieux de moins | Un lead sérieux de plus |
| 4. Closing | Une opportunité de moins : il faut presque toutes les signer | +10 de confiance pour chaque client |
| Bonus. Fidélisation | Santé de chaque compte −8 | Santé de chaque compte +6 |

Réussite à 1 étoile, ou étape pas encore jouée : la mission démarre normalement.

### 5.10 Score, étoiles et niveaux

**Étoiles** (mission réussie seulement) : 1 étoile = objectif atteint (*Acquis*) ; 2 étoiles = *Maîtrise* ; 3 étoiles = *Excellence*. Les seuils sont propres à chaque mission (voir section 6).

**Score sur 100** :

| Statut | Calcul | Plage |
|---|---|---|
| Réussie | 45 + 10 × étoiles + 25 × part de bonnes décisions − 4 × erreurs | 40 à 100 |
| Échouée (objectif non atteint) | 10 + 30 × part de bonnes décisions − 3 × erreurs | 0 à 39 |
| Interrompue (5 erreurs) | 20 × part de bonnes décisions | 0 à 20 |

Puis **3 points sont retirés par aide** utilisée (score final entre 0 et 100). La « part de bonnes décisions » est la moyenne des compétences mobilisées pendant la mission (de 0 à 1). Réussir sans méthode, ou avec des erreurs, rapporte peu.

**Niveaux affichés** : Non acquis · Acquis · Maîtrise · Excellence.

### 5.11 Le bilan et le suivi

À la fin de chaque mission, le **bilan** affiche : statut, étoiles, score, erreurs (sur 5), durée réelle, KPI de l'étape avec leur cible, compétences mobilisées (en %), journal des décisions, rang au classement du poste, et ce qu'il faut retenir.

**Passage automatique à l'étape suivante.** Quand la mission est réussie (et qu'il reste une étape après elle), le bouton principal du bilan devient « Étape suivante : *phase* (10 s) » : un compte à rebours de 10 secondes ouvre ensuite tout seul le briefing de l'étape suivante. Le joueur peut y aller tout de suite en cliquant sur le bouton, cliquer sur « Rester sur le bilan » pour arrêter le compte à rebours et lire tranquillement, ou choisir « Rejouer la mission » / « Changer d'étape ». Après un échec, rien n'est automatique : le bouton principal propose de recommencer la mission. Pas de passage automatique non plus après la dernière étape (Fidélisation) ni en mode démonstration.

L'accueil affiche ensuite :

- la **progression dans le tunnel** (0 à 100) et l'évolution mission après mission ;
- **votre tunnel de conversion** : le taux de chaque étape et le taux global (« sur 1 000 inconnus abordés, X deviennent clients ») ;
- l'**historique**, les **badges**, le **certificat** et le **classement** (même poste, même profil, même exigence) ;
- le **tableau de bord d'équipe** (touche K) : chiffre d'affaires, prévisionnel, marge, rentabilité et tunnel, comparés à sept commerciaux.

L'**export CSV** (onglet Historique) donne une ligne par mission jouée, abandons compris, pour le formateur.

### 5.12 Le journal de quêtes

Inspiré des jeux d'aventure à quêtes, chaque mission est une **quête principale** découpée en 3 à 5 étapes. Le **journal de quêtes** (en haut à gauche, sous l'objectif de la mission) affiche les étapes accomplies (✓), l'étape en cours (▸) avec sa progression chiffrée, et le nombre d'étapes encore cachées (?).

**Règles.**

- Les étapes se débloquent **dans l'ordre** : l'étape suivante n'apparaît qu'une fois l'étape en cours accomplie. Si plusieurs étapes sont remplies en même temps, elles se valident l'une après l'autre.
- Chaque étape accomplie déclenche un message (« Étape de quête accomplie : … ») et un son, et s'inscrit au journal de mission (visible dans le bilan).
- Une étape accomplie le reste, même si la situation change ensuite.
- La **dernière étape est le critère de réussite** de la mission. Quand elle est atteinte, le journal affiche « Quête principale accomplie » et invite à continuer pour viser plus d'étoiles : la mission se termine toujours à la fin du temps simulé (ou quand tous les dossiers sont traités, missions 3 et 4).
- Les premières étapes ne rapportent pas de points à elles seules : elles guident le joueur vers les gestes clés de l'étape du tunnel, dans le bon ordre. Le score reste calculé comme indiqué en 5.10.

| Mission | Étapes de la quête principale (dans l'ordre) |
|---|---|
| 1 · Prospection | Lire un badge et aborder un visiteur de la cible → Obtenir un premier prospect qualifié (RDV fixé) → Obtenir 5 prospects qualifiés (7 en confirmé) |
| 2 · Captation | Régler le site avec Léa (formulaire et appels à l'action) → Traiter un premier lead → Fixer un premier rendez-vous → Qualifier 8 leads (10 en confirmé) |
| 3 · Qualification | Mener un premier appel de découverte → Identifier un lead sérieux (SQL) → Réussir une première démonstration → Réussir 2 démonstrations (3 en confirmé) |
| 4 · Closing | Envoyer une première proposition → Mener une première soutenance → Signer un premier client → Signer 2 clients (3 en confirmé) |
| Bonus · Fidélisation | Traiter un premier sujet client → Obtenir un premier renouvellement → Tenir le trimestre avec au plus 1 client perdu (aucun en confirmé) |

**Intention pédagogique.** Le découpage en quêtes rend visible la **séquence métier** de chaque étape du tunnel (préparer, premier contact, première conversion, volume) et donne au joueur un objectif proche et atteignable à tout moment, au lieu d'un seul objectif chiffré lointain.

---

## 6. Jeu vidéo : les cinq missions en détail

### Mission 1 · Prospection (Inconnu → Prospect)

**Contexte.** Léa, au marketing, a mené la campagne du mois. Sandrine Morel vous confie la tenue du stand Novaborne à la matinale « Solutions PME », au Forum Novaborne. La mission démarre directement au stand : pas de formulaire à remplir avant de jouer.

**Objectif.**

| | Standard | Confirmé |
|---|---|---|
| Prospects qualifiés au salon (rendez-vous fixé) | au moins 5 | au moins 7 |
| Visiteurs qui passent au stand | 14 | 16 |

**Déroulé.** Salon de 9 h à 17 h : les visiteurs arrivent et repartent. Le joueur lit le **badge** en s'approchant (fonction, entreprise, effectif), puis aborde (touche E).

- Visiteur **dans la cible** (dirigeant, DAF, directeur commercial, DSI, responsable ADV d'une PME de 20 à 250 salariés) : accroche ouverte, argument adapté à sa fonction, scan du badge et rendez-vous daté. La **jauge de confiance** du visiteur monte ou baisse selon les réponses.
- Visiteur **hors cible** (étudiant, artisan seul, fournisseur) : rester courtois et écourter.

**Bonnes pratiques.** Lire le badge avant d'investir son temps ; question ouverte ; argument par fonction (DAF → trésorerie, DSI → intégration et sécurité…) ; rendez-vous daté.

**Erreurs.** Information confidentielle divulguée ; temps perdu avec un visiteur hors cible ; vente forcée.

**Frein à éviter.** Aborder tout le monde avec une « offre spéciale salon » et vouloir vendre dès le premier contact.

**Étoiles.** ★★★ au moins 60 % des échanges transformés en prospects et au moins 75 % des échanges avec des visiteurs de la cible · ★★ au moins 45 % des échanges transformés en prospects · ★ objectif atteint.

**KPI du bilan.** Échanges menés au stand · Part des échanges dans la cible (≥ 75 % pour l'excellence) · Taux échange → prospect (≥ 60 % pour l'excellence) · Contacts tièdes, sans prochaine étape datée (≤ 1) · Prospects qualifiés au salon (≥ objectif).

*Le plan de visibilité (canaux, budget, message) n'est plus joué dans le jeu vidéo : c'était une étape de formulaire avant même de jouer. Il reste dans le jeu de plateau (manche 1), où il se joue en équipe en 3 minutes.*

---

### Mission 2 · Captation (Prospect → Lead)

**Contexte.** La campagne a amené 2 400 visiteurs sur le site. Dès le début de la mission, Léa Chevalier (marketing) vient vous demander comment régler le site, puis vous traitez de traiter les leads entrants du lundi au jeudi.

**Objectif.**

| | Standard | Confirmé |
|---|---|---|
| Leads qualifiés d'ici jeudi 18 h | au moins 8 | au moins 10 |
| Délai de rappel d'une demande de démonstration | 2 h ouvrées | 1 h ouvrée |

**Déroulé.**

1. **Réglage du site, en conversation avec Léa.** Plus de formulaire à remplir : Léa pose deux questions dans le jeu. Elle demande d'abord la longueur du formulaire (court : beaucoup de leads mais peu d'informations ; équilibré : bon compromis ; long, 12 champs : beaucoup d'abandons), puis le type d'appels à l'action (un seul « Demander une démo », ou des contenus gradués : guide, étude de cas, webinaire, démonstration).
2. **Leads entrants.** Ils arrivent dans le CRM au fil des jours. Pour chacun, le joueur lit la source, les pages consultées et le message, estime la **maturité** et choisit le traitement :

| Maturité du lead | Bon traitement |
|---|---|
| Découverte du sujet | Envoyer un guide pratique |
| Besoin de preuves | Envoyer une étude de cas chiffrée |
| Envie de voir le produit | Inviter au webinaire de démonstration |
| Projet proche de la décision, demande de démo | Appeler pour fixer un rendez-vous, **dans le délai** |
| Hors cible | Disqualifier poliment |

Une demande de démonstration non rappelée à temps est **perdue** : le prospect prend rendez-vous chez un concurrent (erreur).

**Erreurs.** Contact hors cible traité comme un prospect ; prospect disqualifié à tort ; demande de démonstration non rappelée à temps ou non transformée ; appel commercial prématuré.

**Frein à éviter.** Appeler tout le monde pour « placer » une proposition, même ceux qui découvrent à peine le sujet.

**Étoiles.** ★★★ taux de conversion visiteur → lead ≥ 2,5 % et toutes les demandes de démo rappelées à temps et transformées en rendez-vous · ★★ taux ≥ 2 % · ★ objectif atteint.

**KPI du bilan.** Leads générés · Taux de conversion visiteur → lead (≥ 2,5 %) · Coût par lead (≤ 60 €) · Leads qualifiés (≥ objectif) · Délai moyen de rappel (≤ SLA) · Rendez-vous obtenus.

### Mission 3 · Qualification (Lead → Opportunité)

**Contexte.** Le marketing vous transmet des leads du salon et du site. Du lundi au mercredi, vous les qualifiez par téléphone et décrochez des démonstrations réussies.

**Objectif.**

| | Standard | Confirmé |
|---|---|---|
| Leads à qualifier (terrain / sédentaire) | 5 / 6 | 6 / 7 |
| Dont leads sérieux | 3 / 4 | 3 / 4 |
| Démonstrations réussies d'ici mercredi 18 h | au moins 2 (3 en sédentaire) | au moins 3 (4 en sédentaire) |
| Questions par appel de découverte | 5 | 4 |

**Déroulé.**

1. **Appel de découverte** : questions SPIN (situation, problème, implication, bénéfice), qui révèlent les critères **BANT** (budget, autorité, besoin, échéance). Attention aux standards et aux messageries.
2. **Scoring** : un lead est **sérieux (SQL)** s'il valide au moins 3 critères sur 4, **dont le besoin**.
3. **Décision** : démonstration pour les leads sérieux ; nurturing pour les autres ; disqualification s'il n'y a aucun projet.
4. **Démonstration** : ne montrer que les modules qui répondent aux problèmes exprimés (4 modules au maximum en face à face, 3 en visio). Yanis peut aider à la préparer.

**Erreurs.** Lead sérieux écarté ; démonstration planifiée pour un lead sans projet ; démonstration qui ignore le besoin exprimé ; contournement mensonger d'un standard.

**Frein à éviter.** Dérouler tout le catalogue à chaque démonstration et pousser les leads sans projet.

**Étoiles.** ★★★ scoring 100 % fiable et au moins 3 critères BANT connus en moyenne par lead · ★★ scoring fiable à 80 % · ★ objectif atteint.

**KPI du bilan.** Leads qualifiés (appels aboutis) · Taux de qualification (SQL ÷ leads qualifiés) · Démonstrations réussies (≥ objectif) · Fiabilité du scoring (100 %) · Critères BANT connus par lead (≥ 3).

### Mission 4 · Closing (Opportunité → Client)

**Contexte.** Fin de trimestre : vos opportunités attendent une proposition. Huit jours ouvrés pour construire, soutenir, négocier et relancer jusqu'à la signature.

**Objectif.**

| | Standard | Confirmé |
|---|---|---|
| Opportunités | 3 | 4 |
| Signatures | au moins 2 | au moins 3 |
| Objections à traiter par soutenance | 2 | 3 |

**Déroulé.**

1. **Proposition** dans le configurateur : offre, nombre de licences, engagement, options, remise. Le prix est recalculé en direct. Dimensionner au **juste besoin**.
2. **Remise** : jusqu'à 10 % en autonomie. Au-delà, aller voir Sandrine Morel **avec une contrepartie** (engagement de 3 ans, paiement annuel d'avance…), 20 % au maximum.
3. **Soutenance** (en salon client en terrain, en visio en sédentaire) : rappeler les enjeux, choisir l'argument qui correspond à la **motivation dominante** du client (SONCAS : sécurité, orgueil, nouveauté, confort, argent, sympathie), traiter les objections, verrouiller la suite.
4. **Relance** : un client qui réfléchit passe « À relancer » ; il faut le relancer dans les 2 jours, avec un apport (cas client, réponse précise), sinon le concurrent signe.

**Erreurs.** Offre ou licences mal dimensionnées ; remise hors délégation ou contrepartie non respectée ; dénigrement ou fausse information ; fausse urgence ; pression ; relance oubliée.

**Frein à éviter.** Forcer la signature à coups de remise maximale, de fausse urgence et de licences en trop : le client signe… et part au premier renouvellement.

**Étoiles.** ★★★ toutes les opportunités signées, remise moyenne ≤ 10 % et au plus une erreur · ★★ remise moyenne ≤ 12 % · ★ objectif atteint.

**KPI du bilan.** Taux de closing · CLV projetée des clients signés · Panier moyen (ARR par contrat) · Remise moyenne (≤ 10 %) · Cycle de vente moyen (≤ 45 jours) · Coût d'acquisition (CPA ≤ 600 €).

### Mission bonus · Fidélisation (Client → Client fidèle)

**Contexte.** Vous reprenez un portefeuille de clients pour un trimestre (12 semaines). Plusieurs contrats arrivent à renouvellement. Inès Laurent vous épaule.

**Objectif.**

| | Standard | Confirmé |
|---|---|---|
| Clients en portefeuille (terrain / sédentaire) | 5 / 6 | 6 / 7 |
| Départs tolérés | 1 au maximum | aucun |

**Déroulé.** Chaque client a une **santé** (0 à 100). Des événements arrivent dans le CRM, avec une échéance : incidents, baisses d'utilisation, renouvellements, opportunités, changements d'interlocuteur.

- Traiter chaque événement **avant son échéance**.
- Avant chaque renouvellement, organiser une **revue d'activité (QBR)**. Un client dont la santé passe **sous 60 sans QBR** risque de partir. En terrain, une QBR en face à face rapporte +7 points de santé, mais prend environ une journée d'organisation.
- Ne proposer une **vente additionnelle** qu'à un client satisfait ; demander des **recommandations** aux promoteurs.
- En **semaine 6**, lancer l'**enquête de satisfaction** (NPS) auprès de tous et rappeler les détracteurs.
- Points de suivi : au plus un par semaine et par client.

**Erreurs.** Incident ou changement d'interlocuteur ignoré ; vente additionnelle sur un compte fragile ; sur-vente ; enquête biaisée ; recommandation demandée à un client insatisfait ; pression au renouvellement ; client perdu.

**Frein à éviter.** Oublier ses clients une fois signés, ou leur revendre n'importe quoi au mauvais moment.

**Étoiles.** ★★★ aucun départ, NPS ≥ +30 et rétention nette du revenu ≥ 105 % · ★★ aucun départ · ★ objectif atteint.

**KPI du bilan.** Rétention · Churn · Rétention nette du revenu (NRR ≥ 105 %) · CLV moyenne (ARR × marge × durée de vie) · Recommandations obtenues.

---

## 7. Tableau des KPI

| Étape | KPI | Calcul | Cible dans le jeu |
|---|---|---|---|
| Prospection | Part des échanges dans la cible | Échanges avec des visiteurs de la cible ÷ échanges menés | ≥ 75 % (excellence) |
| Prospection | Taux échange → prospect | Prospects qualifiés ÷ échanges menés | ≥ 60 % (excellence), ≥ 45 % (maîtrise) |
| Prospection | Contacts tièdes | Échanges conclus sans prochaine étape datée | ≤ 1 |
| Captation | Taux de conversion visiteur → lead | Leads ÷ visiteurs du site | ≥ 2,5 % (excellence), ≥ 2 % (maîtrise) |
| Captation | Coût par lead (CPL) | Coût des contenus ÷ leads | ≤ 60 € |
| Captation | Délai de rappel | Temps moyen avant rappel d'une demande de démo | ≤ 2 h (standard), ≤ 1 h (confirmé) |
| Qualification | Taux de qualification | Leads sérieux ÷ leads qualifiés | — |
| Qualification | Fiabilité du scoring | Décisions justes ÷ décisions | 100 % (excellence), 80 % (maîtrise) |
| Qualification | Couverture BANT | Critères connus par lead, en moyenne | ≥ 3 sur 4 |
| Closing | Taux de closing | Clients signés ÷ opportunités | ≥ objectif |
| Closing | Remise moyenne | Moyenne des remises accordées | ≤ 10 % |
| Closing | Panier moyen | ARR moyen par contrat | — |
| Closing | Cycle de vente | Durée moyenne jusqu'à la signature | ≤ 45 jours |
| Closing | Coût d'acquisition (CPA) | Coûts commerciaux ÷ clients signés | ≤ 600 € |
| Fidélisation | Rétention / churn | Clients conservés (ou perdus) ÷ clients | selon l'exigence |
| Fidélisation | NRR | Revenu des clients en fin ÷ revenu en début | ≥ 105 % |
| Fidélisation | NPS | % promoteurs − % détracteurs | ≥ +30 |
| Toutes | CLV | ARR × marge brute (80 %) × durée de vie | — |
| Toutes | Taux de conversion global | Produit des taux de chaque étape | « sur 1 000 inconnus, X clients » |

### Le tableau de bord avant / après

Le joueur saisit à la **connexion** (après « Commencer ») ses KPI actuels, réels ou estimés, avec une période de référence ; tous les champs sont facultatifs et modifiables plus tard. Il peut aussi **importer un fichier** (Excel .xlsx, CSV ou JSON, par bouton ou glisser-déposer) : les KPI sont reconnus par leur nom en français ou en anglais et par leurs sigles (CPL, CAC, NPS, churn, win rate…), en lignes ou en colonnes ; les pourcentages au format Excel (0,25) sont convertis (25 %). Les champs remplis sont surlignés, les lignes non reconnues listées, et rien n'est enregistré avant validation du joueur. Un modèle CSV est téléchargeable depuis le même écran. La lecture se fait entièrement dans le navigateur : aucun fichier n'est envoyé. Le jeu enregistre à la fin de chaque mission (réussie, échouée ou interrompue) les valeurs numériques des mêmes KPI. L'onglet **Avant / après** du tableau de bord (touche K, ou bouton « Avant / après » de l'accueil) affiche pour chacun : avant, après (dernière mission jouée de chaque étape, pour le profil en cours), évolution colorée selon le sens du KPI (un coût ou un délai qui baisse est une amélioration) et cible du jeu. Quatre tuiles résument : KPI améliorés, KPI à travailler, nombre de KPI saisis avant et mesurés après. Le tableau s'exporte en CSV.

Sur l'accueil, chaque carte d'étape du tunnel affiche les KPI de l'étape en face, avec la dernière valeur mesurée (vert : cible atteinte ; rouge : cible manquée ; « — » : étape pas encore jouée). Le survol donne le libellé complet, la valeur « avant » et la cible.

| Étape | KPI du tableau avant / après |
|---|---|
| Prospection | Prospects qualifiés · taux échange → prospect · part des échanges dans la cible (≥ 75 %) · contacts tièdes, sans prochaine étape datée (≤ 1) |
| Captation | Leads qualifiés · taux de conversion visiteur → lead (≥ 2,5 %) · coût par lead (≤ 60 €) · délai moyen de rappel (≤ 2 h) · rendez-vous obtenus |
| Qualification | Taux de qualification (SQL ÷ leads traités) · fiabilité du scoring (100 %) · critères BANT connus par lead (≥ 3 / 4) · démonstrations réussies · taux lead → opportunité |
| Closing | Taux de closing · chiffre d'affaires signé (ARR) · panier moyen · remise moyenne (≤ 10 %) · cycle de vente (≤ 45 jours) · coût d'acquisition client (≤ 600 €) |
| Fidélisation | Taux de rétention · taux d'attrition (churn) · rétention nette du revenu (≥ 105 %) · valeur vie client (CLV) · NPS (≥ +30) · recommandations |
| Tunnel global | Conversion globale prospect → client (produit des taux des étapes 2 à 4) · atteinte des objectifs (part des missions réussies) |

Les **taux et ratios** se comparent directement ; les **volumes** (prospects, leads, chiffre d'affaires) dépendent de la période et servent surtout au débriefing.

---

## 8. Jeu de plateau : règles complètes

### 8.1 But du jeu

Chaque équipe est un commercial de Novaborne. Elle commence avec **20 contacts inconnus** et doit en faire des **clients fidèles**, en traversant les cinq étapes du tunnel, une manche par étape. L'équipe qui termine avec le **meilleur score** (proche de la valeur de ses clients, corrigée de sa façon de travailler) gagne.

### 8.2 Matériel

| Élément | Quantité |
|---|---|
| Plateau central (A3, ou deux A4 à assembler) : les 5 étapes, les pioches, le plan de visibilité, les messages, la légende | 1 |
| Plateau d'équipe « Mon tunnel » : 7 cases (Inconnus, Prospects, Leads, Opportunités, Clients, Clients fidèles, Perdus), compteurs d'erreurs et d'aides | 1 par équipe |
| Feuille de marque (plan de visibilité, KPI manche par manche, score) | 1 par équipe |
| Cartes Situation, 6 par étape (Prospection, Captation, Qualification, Closing, Fidélisation) | 30 |
| Cartes Imprévu | 6 |
| Cartes Quête (1 par manche) et carte règle des quêtes | 6 |
| Cartes réponse A, B, C | 3 par équipe |
| Jetons Contact | 20 par équipe |
| Jetons Erreur | 25 |
| Jetons Aide | 2 par équipe |
| Dé à six faces, crayons | 1 dé |

Tout est dans [plateau/novateur-plateau.pdf](../plateau/novateur-plateau.pdf) (20 pages).

### 8.3 Les rôles

- **L'animateur** (le formateur ou un joueur) lit les cartes, révèle et explique le corrigé, tient le temps et arbitre. Il ne joue pas.
- **Les équipes** discutent, répondent, déplacent leurs jetons et tiennent leur feuille de marque.

### 8.4 Mise en place (5 minutes)

1. Poser le plateau central au milieu de la table.
2. Trier les cartes Situation par couleur (une pioche par étape), mélanger chaque pioche et la poser sur son emplacement. Mélanger les cartes Imprévu.
3. Chaque équipe prend un plateau d'équipe, une feuille de marque, ses cartes A, B, C et 2 jetons Aide, et place **20 jetons Contact** dans la case « Inconnus ».
4. Les jetons Erreur restent en réserve.
5. L'animateur présente le tunnel, les quatre symboles et la règle du tunnel.

### 8.5 Les quatre symboles

| Symbole | Sens | Effet |
|---|---|---|
| ✓ Bonne pratique | Ce qu'un bon commercial fait | Des contacts avancent d'une case (nombre selon la manche). Cocher une bonne pratique. |
| ~ À revoir | Un manque, pas une faute | Captation : 1 contact avance. Autres manches : rien ne bouge. |
| ✗ Erreur | Faute professionnelle | Prendre un jeton Erreur. Rien ne bouge. |
| ⚠ Frein à la conversion | Pression, fausse urgence, vente forcée | Prendre un jeton Erreur **et** placer 1 contact de la case de départ dans « Perdus ». |

### 8.6 La règle du tunnel

> On ne fait avancer que les contacts que l'on a.

Une bonne réponse déplace des jetons de la **case de départ** de la manche vers la case suivante, **dans la limite de ce qu'il y a dans la case de départ**. S'il n'y a plus de jeton à déplacer, la bonne réponse rapporte quand même son point de bonne pratique, mais aucun contact n'avance. C'est ainsi qu'une étape ratée en amont limite toutes les suivantes.

### 8.7 Déroulé d'une situation (environ 2 minutes)

1. L'animateur pioche la carte et lit à voix haute la situation et les trois réponses A, B, C, sur le même ton. Il ne lit **pas** le corrigé.
2. Chaque équipe discute **30 secondes** à voix basse.
3. *Facultatif* : une équipe peut dépenser un **jeton Aide** (−3 points). L'animateur lui montre en secret une réponse qui est une erreur (✗ ou ⚠).
4. Chaque équipe pose sa carte réponse **face cachée**.
5. « 3, 2, 1 » : toutes les équipes retournent leur carte en même temps.
6. L'animateur lit le corrigé et l'explique. Il peut demander à une équipe qui s'est trompée ce qui l'a tentée.
7. Chaque équipe applique l'effet sur son plateau et coche sa feuille de marque.

### 8.8 Les cinq manches

| Manche | Case de départ → case d'arrivée | Déroulé | ✓ | ~ |
|---|---|---|---|---|
| **1. Prospection** | Inconnus → Prospects | a) Plan de visibilité ; b) 3 situations de salon | 1 contact | rien |
| **2. Captation** | Prospects → Leads | 1 Imprévu, puis 4 situations | 2 contacts | 1 contact |
| **3. Qualification** | Leads → Opportunités | 1 Imprévu, puis 4 situations | 1 contact | rien |
| **4. Closing** | Opportunités → Clients | 1 Imprévu, puis 4 situations | 1 contact | rien |
| **5. Fidélisation** | Clients → Clients fidèles | 1 Imprévu, puis 4 situations, puis le dé | 1 contact | rien |

#### Manche 1 · Le plan de visibilité (3 minutes)

Chaque équipe coche sur sa feuille de marque les canaux qu'elle achète, **sans dépasser 5 000 €**, et **un seul** message de campagne. Les choix sont secrets, puis révélés ensemble.

| Canal | Coût | Prospects gagnés |
|---|---|---|
| LinkedIn Ads ciblées | 2 400 € | 2 |
| Google Ads (recherche) | 1 800 € | 3 |
| Référencement naturel | 1 400 € | 2 |
| Social selling | 300 € | 1 |
| E-mailing aux contacts pro | 400 € | 1 |
| Achat d'un fichier de 20 000 e-mails | 900 € | 1 + ✗ (RGPD) |
| Affichage dans le métro | 3 200 € | 0 + ✗ (hors cible) |
| Spot radio grand public | 3 800 € | 0 + ✗ (hors cible) |

| Message | Effet |
|---|---|
| Bénéfice client | +1 prospect |
| Preuve | +1 prospect |
| Superlatif | 0 |
| Jargon | 0 |
| Prix le plus bas | −1 prospect |

Les prospects gagnés passent de « Inconnus » à « Prospects ». Chaque piège donne un jeton Erreur. Le meilleur plan possible rapporte **8 prospects** (par exemple Google Ads, référencement naturel, social selling, e-mailing et un message « bénéfice client », pour 3 900 €). Dépenser tout le budget n'est pas un objectif.

Puis **3 situations de salon** (pioche Prospection) : chaque ✓ fait passer 1 inconnu en prospect.

À la fin de la manche, chaque équipe calcule son **coût par prospect** = budget dépensé ÷ prospects gagnés (plan + message + salon).

#### Manches 2 à 5

Au début de chaque manche, l'animateur lit **1 carte Imprévu** à toutes les équipes, selon le même déroulé : ✓ rapporte 1 bonne pratique, ✗ donne 1 jeton Erreur, ~ ne fait rien. **Aucun contact ne bouge sur un imprévu.** Puis il lit **4 situations** de la pioche de l'étape.

#### Fin de la manche 5 : le lancer de dé

Pour **chaque client qui n'est pas devenu fidèle**, l'équipe lance le dé : sur **1 ou 2**, le client part chez un concurrent (case « Perdus ») ; sur 3 à 6, il reste (client conservé). Les clients fidèles ne lancent pas le dé.

### 8.9 Fin de chaque manche : les KPI

Chaque équipe remplit la ligne de l'étape sur sa feuille de marque :

- **Contacts en entrée** : jetons dans la case de départ au début de la manche ;
- **Contacts convertis** : jetons arrivés dans la case suivante pendant la manche ;
- **Taux de conversion** = convertis ÷ entrée.

L'animateur fait lire les taux à voix haute et les note au tableau (une colonne par étape, une ligne par équipe) : les **fuites du tunnel** deviennent visibles.

### 8.9 bis Les cartes Quête

Comme le journal de quêtes du jeu vidéo (5.12), chaque manche a sa **carte Quête** de 3 étapes. Au début de la manche, l'animateur la pose face visible sur le plateau central et la lit. À la fin de la manche, chaque équipe valide ses étapes **dans l'ordre** : une étape ne compte que si les précédentes sont validées. Elle note le nombre d'étapes validées (0 à 3) sur sa feuille de marque.

| Manche | Quête | Étape 1 | Étape 2 | Étape 3 |
|---|---|---|---|---|
| 1 · Prospection | Ouvrir le tunnel | Plan de visibilité sans canal piège | Au moins 1 ✓ au salon | Au moins 8 prospects en fin de manche |
| 2 · Captation | Transformer l'intérêt | Faire avancer un premier lead (✓ ou ~) | Aucune Erreur (✗ ou ⚠) dans la manche, Imprévu compris | Au moins 6 leads en fin de manche |
| 3 · Qualification | Trier les leads sérieux | Une première ✓ en Qualification | Aucun frein ⚠ dans la manche | Au moins 3 opportunités en fin de manche |
| 4 · Closing | Signer sans forcer | Signer un premier client (une ✓) | Aucune Erreur (✗ ou ⚠) dans la manche, Imprévu compris | Au moins 2 clients en fin de manche |
| 5 · Fidélisation | Garder ses clients | Un premier client fidèle | ✓ à l'Imprévu de la manche | Au plus 1 client parti au lancer de dé |

**Récompenses.** 1 point par étape validée (15 au maximum sur la partie). Quête accomplie (les 3 étapes) : l'équipe reprend 1 jeton Aide, sans dépasser 2 jetons en main. Une équipe bloquée par 5 Erreurs peut encore valider les étapes qui ne demandent pas de faire avancer des contacts.

**Pourquoi des quêtes.** Les étapes suivent la même séquence que dans le jeu vidéo : se préparer, réussir un premier contact, puis faire du volume. Les étapes « aucune Erreur » et « aucun frein » récompensent la manière de vendre, pas seulement le résultat.

### 8.10 Cinq erreurs au maximum

À la **5e Erreur**, le manager retire le dossier à l'équipe : **ses contacts ne bougent plus** jusqu'à la fin de la partie, y compris au lancer de dé (ses clients non fidèles sont alors tous conservés pour 1 an, sans possibilité de devenir fidèles). Elle continue à répondre et à marquer des bonnes pratiques, pour apprendre.

### 8.11 Score final

| Élément | Points |
|---|---|
| Chaque client fidèle (reste 3 ans, CLV 90 000 €) | +9 |
| Chaque client conservé, non fidèle (reste 1 an, CLV 30 000 €) | +3 |
| Chaque bonne pratique cochée (situations et imprévus) | +1 |
| Chaque étape de quête validée (3 par manche au maximum) | +1 |
| Chaque Erreur | −4 |
| Chaque jeton Aide dépensé | −3 |

En cas d'égalité, l'équipe qui a le moins d'Erreurs gagne ; puis celle qui a le plus de clients fidèles.

Indicateurs de fin de partie, sur la feuille de marque :

- **Taux de rétention** = clients restants ÷ clients signés ;
- **CLV** = clients fidèles × 90 000 € + clients conservés × 30 000 € ;
- **Conversion globale du tunnel** = clients restants ÷ 20 ;
- **Notre plus grosse fuite** : l'étape au taux le plus faible, et pourquoi.

### 8.12 Variantes

| Variante | Changement |
|---|---|
| **Confirmé** | Budget de 4 500 € à la manche 1, 4 situations au salon, 1 seule Aide par équipe |
| **Sans animateur** | L'équipe à gauche de celle qui a le plus de contacts lit la carte et ne répond pas à cette situation ; le rôle tourne à chaque carte |
| **Express (30 min)** | 2 situations par manche au lieu de 4, pas d'imprévu |
| **Tunnel ouvert** | Les équipes jouent à découvert : chacune voit les plateaux des autres, ce qui permet de comparer les fuites en direct |

### 8.13 Temps conseillé

| Temps | Étape |
|---|---|
| 5 min | Mise en place et présentation |
| 12 min | Manche 1 (plan de visibilité et salon) |
| 4 × 8 min | Manches 2 à 5 |
| 3 min | Lancer de dé, calcul des scores et de la CLV |
| 15 min | Débriefing |

---

## 9. Exemple de partie commentée (plateau)

L'équipe **Bleue** joue en standard. Elle part de 20 inconnus.

**Manche 1 · Prospection.** Plan : Google Ads (1 800 €), référencement naturel (1 400 €), social selling (300 €), e-mailing (400 €) = 3 900 € → 3 + 2 + 1 + 1 = 7 prospects. Message « bénéfice client » : +1 → 8 prospects. Salon : ✓, ✓, ~ → +2.
*Fin de manche : 10 prospects, 10 inconnus. Coût par prospect : 3 900 ÷ 10 = 390 €. Bonnes pratiques : 2.*

**Manche 2 · Captation.** Imprévu : ✓ (+1 bonne pratique). Situations : ✓ (2 leads), ✓ (2 leads), ~ (1 lead), ✗ (Erreur 1).
*Fin de manche : 5 leads ; entrée 10, convertis 5, taux 50 %.*

**Manche 3 · Qualification.** Imprévu : ✗ (Erreur 2). Situations : ✓ (1 opportunité), ~ (rien), ✓ (1 opportunité), ⚠ (Erreur 3 et 1 lead perdu).
*Fin de manche : 2 opportunités, 2 leads restants, 1 perdu ; entrée 5, convertis 2, taux 40 %.*

**Manche 4 · Closing.** Imprévu : ✓. Situations : ✓ (1 client), ✓ (1 client), ~, ✓, mais il n'y a plus d'opportunité : la bonne pratique compte, aucun contact n'avance.
*Fin de manche : 2 clients ; entrée 2, convertis 2, taux 100 %.*

**Manche 5 · Fidélisation.** Imprévu : ~. Situations : ✓ (1 client fidèle), ~, ✗ (Erreur 4), ~. Dé pour le client non fidèle : 4 → conservé.

**Score.** 1 fidèle × 9 + 1 conservé × 3 + 12 bonnes pratiques (2 + 3 + 2 + 4 + 1) − 4 erreurs × 4 = **8 points**. CLV : 120 000 €. Conversion globale : 2 ÷ 20 = 10 %.

**Lecture au débriefing.** L'équipe Bleue a été parfaite en Closing (100 %), mais n'avait que 2 opportunités à signer : sa vraie fuite est la **qualification** (40 %, dont un frein qui lui a fait perdre un lead). Ses 4 erreurs lui coûtent plus que ce que lui rapportent ses clients. C'est exactement le message du jeu.

---

## 10. Cas particuliers et arbitrage (plateau)

| Situation | Décision |
|---|---|
| Une ✓ en Captation doit faire avancer 2 contacts, mais il ne reste qu'1 prospect | 1 seul contact avance ; la bonne pratique compte |
| Un frein ⚠ alors que la case de départ est vide | Seulement le jeton Erreur ; aucun contact ne passe dans « Perdus » |
| Une équipe dépasse le budget de 5 000 € | Elle retire le canal le plus cher qu'elle a coché jusqu'à repasser sous le budget |
| Une équipe ne coche aucun message | Elle n'a ni bonus ni malus de message |
| Une équipe atteint 5 Erreurs au milieu d'une manche | Ses contacts ne bougent plus dès la situation suivante ; ce qui a déjà bougé reste acquis |
| Une équipe n'a pas posé sa carte à « 3, 2, 1 » | Elle ne marque rien pour cette situation (ni point, ni erreur) |
| Une équipe a dépensé une Aide et choisit quand même la réponse montrée | Elle applique normalement le résultat (Erreur comprise) |
| Les cartes d'une pioche sont épuisées | Mélanger les cartes déjà lues de cette étape et continuer |
| Contestation d'un corrigé | L'animateur tranche ; la discussion est notée pour le débriefing, c'est souvent la meilleure partie |

---

## 11. Correspondance jeu vidéo ↔ jeu de plateau

| Jeu vidéo | Jeu de plateau |
|---|---|
| Contacts qui changent d'étape dans le CRM | Jetons Contact qui avancent case par case |
| Campagne de visibilité (mission 1 : menée par le marketing, le joueur arrive au salon) | Plan de visibilité de la manche 1 : 8 canaux, 5 messages, budget, pièges (gardé dans le jeu de plateau, où il se joue en 3 minutes et en équipe) |
| Dialogues à réponses mélangées | Cartes Situation à trois réponses, corrigé au bas de la carte |
| Retours ✓, « à revoir », erreur | Symboles ✓, ~, ✗ |
| Frein à la conversion (−6 au tunnel) | Symbole ⚠ : une Erreur et un contact perdu |
| 5 erreurs au maximum | À la 5e Erreur, les contacts ne bougent plus |
| Aides des collègues (−3 points) | Jetons Aide (−3 points) |
| Deux imprévus par mission | Une carte Imprévu par manche (manches 2 à 5) |
| Parcours enchaîné (option) | Toujours actif : c'est la règle du tunnel |
| Bilan avec KPI | Feuille de marque : coût par prospect, taux par étape, rétention, CLV |
| CLV qui dépend de la façon de vendre | Score fondé sur la valeur client (fidèle 9, conservé 3) |

**Usage conseillé** : le jeu de plateau en **ouverture** (une séance, tout le tunnel, en groupe), puis le jeu vidéo pour **approfondir** chaque étape individuellement.

---

## 12. Débriefing et évaluation

### Questions de débriefing

1. Où votre tunnel a-t-il le plus fui ? Qu'est-ce que cela a coûté aux étapes suivantes ?
2. Une équipe (ou un joueur) a-t-elle réussi le Closing mais eu peu de clients ? Pourquoi ?
3. Quel piège du plan de visibilité était le plus tentant ? Pourquoi un fichier acheté est-il une faute, et pas une maladresse ?
4. Les freins à la conversion font perdre un contact en plus de l'erreur. Que se passe-t-il dans la réalité ?
5. Pourquoi un client fidèle vaut-il trois fois plus qu'un client signé ? Combien coûte un client perdu ?
6. Quelles aides auriez-vous pu éviter en vous préparant ? Dans une entreprise, qui sont vos « aides » ?
7. Terrain ou sédentaire : qu'est-ce qui change dans votre façon de convertir ? (jeu vidéo)
8. Chaque remise accordée avait-elle une contrepartie ? (mission 4)

### Grille d'évaluation proposée

| Critère | Jeu vidéo | Jeu de plateau |
|---|---|---|
| Atteinte des objectifs | Statut et étoiles de chaque mission | Clients restants, conversion globale |
| Qualité de la méthode | Part de bonnes décisions, compétences | Nombre de bonnes pratiques |
| Éthique et conformité | Nombre d'erreurs et de freins | Jetons Erreur, contacts perdus |
| Autonomie | Aides utilisées | Jetons Aide dépensés |
| Pilotage par les KPI | Lecture du bilan, taux du tunnel | Feuille de marque complète, « plus grosse fuite » identifiée |

Les résultats du jeu vidéo s'exportent en CSV (onglet Historique) ; ceux du plateau se lisent sur les feuilles de marque.

---

## 13. Glossaire

| Terme | Définition |
|---|---|
| **ARR** | Revenu annuel récurrent d'un contrat d'abonnement |
| **BANT** | Critères de qualification : Budget, Autorité (qui décide), Besoin, Temps (échéance) |
| **Churn** | Part des clients perdus sur une période |
| **CLV** | Valeur vie client : ce qu'un client rapporte sur toute la durée de la relation (ARR × marge × durée de vie) |
| **CPA** | Coût d'acquisition d'un client |
| **CPL** | Coût par lead |
| **Délégation de remise** | Remise maximale qu'un commercial peut accorder sans l'accord de son manager |
| **ICP** | Cible idéale (Ideal Customer Profile) : ici, PME de 20 à 250 salariés |
| **Lead** | Contact identifié qui a montré un intérêt (formulaire, contenu téléchargé…) |
| **Lead sérieux (SQL)** | Lead qualifié par le commercial, qui porte un vrai projet (au moins 3 critères BANT sur 4, dont le besoin) |
| **NPS** | Indicateur de satisfaction : % de promoteurs − % de détracteurs |
| **NRR** | Rétention nette du revenu : revenu des clients existants en fin de période ÷ en début (ventes additionnelles comprises, départs déduits) |
| **Nurturing** | Suivi d'un lead pas encore prêt, par des contenus adaptés, jusqu'à ce qu'il le soit |
| **Opportunité** | Lead sérieux qui a vu une démonstration réussie et attend une proposition |
| **Prospect** | Contact de la cible, identifié et engagé sur une prochaine étape |
| **QBR** | Revue d'activité trimestrielle avec un client : résultats obtenus, prochaines étapes |
| **SLA** | Délai de traitement garanti (ici, délai de rappel d'une demande de démonstration) |
| **SONCAS** | Motivations d'achat : Sécurité, Orgueil, Nouveauté, Confort, Argent, Sympathie |
| **SPIN** | Méthode de questionnement : Situation, Problème, Implication, Bénéfice (Need-payoff) |
| **Taux de closing** | Clients signés ÷ opportunités |
| **Tunnel de conversion** | Suite des étapes qui mènent un inconnu jusqu'au client fidèle |

---

*NovaTeur · contenu sous licence CC BY-SA 4.0. Entreprises, personnes et données fictives.*
