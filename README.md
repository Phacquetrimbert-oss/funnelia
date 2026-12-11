# NovaTeur

**Simulateur 3D de conversion commerciale B2B, en français et en anglais.**
Vous êtes commercial chez Novaborne, éditeur de logiciel fictif installé à La Défense. Mission après mission, vous faites avancer vos contacts dans le tunnel de conversion : **Prospect → Lead → Opportunité → Client**, puis vous les fidélisez.

**[▶ Jouer en ligne](https://phacquetrimbert-oss.github.io/funnelia/)** · **[▶ Voir la démo de 5 minutes](https://phacquetrimbert-oss.github.io/funnelia/?demo)** (le jeu se joue seul, avec des légendes)

![Aperçu de NovaTeur : accueil, briefing, animation de départ, plateau commercial, hall, tableau de bord, accueil en anglais](docs/img/apercu.gif)

## Jouer

- **En ligne :** https://phacquetrimbert-oss.github.io/funnelia/ (code source : https://github.com/Phacquetrimbert-oss/funnelia)
- **En ligne, sur Vercel :** https://funnelia-tau.vercel.app (même jeu, avec le kit du jeu de plateau : https://funnelia-tau.vercel.app/plateau/novateur-plateau.pdf)
- **Sur votre ordinateur, sans installation :** téléchargez le dépôt (bouton *Code → Download ZIP*), décompressez-le, puis **double-cliquez sur `index.html`**. Le jeu fonctionne sans connexion internet et sans serveur.

Navigateurs testés : Chrome et Safari récents. Une carte graphique intégrée suffit (qualité « Moyen » par défaut, ajustée automatiquement si l'ordinateur peine).

## Ce que l'on apprend

| Mission | Passage dans le tunnel | Ce que le joueur fait |
|---|---|---|
| 1. Prospection | Inconnu → Prospect | Répartit un budget de visibilité entre des canaux, puis tient un stand de salon et qualifie les visiteurs à leur badge. |
| 2. Captation | Prospect → Lead | Règle le formulaire et l'appel à l'action du site, lit les signaux de comportement, rappelle vite les demandes de démonstration. |
| 3. Qualification | Lead → Opportunité | Mène des découvertes (SPIN, BANT), écarte les leads sans projet, fait des démonstrations ciblées. |
| 4. Closing | Opportunité → Client | Dimensionne l'offre, traite les objections, ne concède une remise que contre une contrepartie. |
| Bonus. Fidélisation | Client → Client fidèle | Suit la santé des comptes, prépare les renouvellements, mesure la satisfaction sans biais. |

Chaque mission existe en profil **terrain** ou **sédentaire** et en exigence **standard** ou **confirmé**. Le bilan donne un score, des indicateurs (KPI) et les erreurs commises ; les résultats s'exportent en CSV pour le formateur.

**Parcours enchaîné** (option de l'accueil) : chaque mission hérite du résultat de la précédente. Une étape ratée laisse moins de matière à la suivante (moins de prospects entrants, un lead sérieux ou une opportunité de moins, des clients en moins bonne santé) ; une étape réussie avec au moins 2 étoiles donne un petit avantage. Ce qu'on rate en amont se paie en aval.

Règles pour les joueurs : [REGLES-DU-JEU.md](REGLES-DU-JEU.md). Document de référence complet (gameplay, règles des deux versions, missions, KPI, exemple de partie, glossaire) : [docs/gameplay-et-regles.md](docs/gameplay-et-regles.md).

## Version physique : le jeu de plateau

Le même tunnel se joue autour d'une table, en 45 à 60 minutes, pour 2 à 5 équipes et un animateur. Les équipes partent de 20 contacts inconnus ; à chaque manche, l'animateur lit des situations et toutes les équipes répondent en même temps (A, B ou C). Une bonne réponse fait avancer des contacts à l'étape suivante, seulement s'il en reste : le tunnel se vide par le haut. Mêmes étapes, mêmes couleurs, mêmes canaux, mêmes règles du métier que le jeu vidéo (5 erreurs au maximum, aides payantes, imprévus, CLV).

- **Kit à imprimer (PDF, 20 pages)** : [plateau/novateur-plateau.pdf](plateau/novateur-plateau.pdf) : règles, fiche de l'animateur, plateau central A3, plateau d'équipe, feuille de marque avec les KPI, 36 cartes Situation et Imprévu, 6 cartes Quête, cartes réponse, jetons.
- **Source** : [plateau/kit.html](plateau/kit.html) (cartes générées à partir des données en bas du fichier). Après une modification : `sh outils/imprimer-plateau.sh`.

Formateurs : voir le [guide du formateur](docs/guide-formateur.md).

**Démo de 5 minutes** : [lien direct](https://phacquetrimbert-oss.github.io/funnelia/?demo), bouton « Démo (5 min) » de l'accueil, ou `index.html?demo` en local. Le jeu se joue seul, chapitre par chapitre, avec des légendes ; → chapitre suivant, Espace pause, Échap quitter.

## Commandes

| Action | Clavier |
|---|---|
| Se déplacer | Flèches ↑ ↓ ← → (ou Z Q S D, W A S D) |
| Regarder | souris (clic dans la scène) |
| Interagir (parler, agir) | Entrée (ou E, Espace) |
| CRM | Tab |
| Tableau de bord · équipe · guide · plan · aide | K · O · G · P · H |
| Accélérer le temps · son | F · M |
| Pause et menu | Échap |

Tout se joue aussi à la souris, et au tactile sur tablette.

## Organisation du projet

| Élément | Rôle |
|---|---|
| `index.html`, `style.css`, `script.js` | Le jeu : une page, une feuille de style, un script (Three.js r128). |
| `textes/` | Textes du jeu en français et en anglais, côte à côte (`{ fr, en }`). L'extraction depuis `script.js` est progressive : le catalogue commercial est le premier extrait. |
| `assets/personnages/` | Personnages 3D (glTF, CC0), encodés en `.js` pour fonctionner sans serveur. |
| `vendor/`, `fonts/` | Three.js r128 et la police Inter, copiés localement : aucun appel réseau. |
| `outils/` | `verifier-textes.py` (FR/EN synchronisés), `verifier-donnees.py` (aucune donnée personnelle, historique compris), `preparer-personnage.py` (allègement des modèles 3D), `remplacer-auteur.sh` (adresse des commits)., `construire-site.sh` (fichiers publiés), `imprimer-plateau.sh` (PDF du jeu de plateau). |
| `docs/` | Choix de conception, mesures de performance, guides. |
| `plateau/` | Version physique : kit à imprimer (`kit.html`) et son PDF. |
| `vercel.json` | Publication sur Vercel : construit le site avec `outils/construire-site.sh` (le même script que GitHub Pages). |

Le jeu doit toujours s'ouvrir par double-clic : pas de module ES, pas de chargement de fichier par `fetch`, et Three.js reste en r128. Les raisons sont expliquées dans [CONTRIBUTING.md](CONTRIBUTING.md).

Documentation : [gameplay et règles](docs/gameplay-et-regles.md) · [game design](docs/game-design.md) · [performances](docs/performances.md) · [interface](docs/ux.md) · [ouverture du code](docs/open-source.md) · [ajouter une mission](docs/ajouter-une-mission.md) · [guide du formateur](docs/guide-formateur.md).

## Contribuer

Les contributions sont bienvenues : corrections, traductions, nouvelles situations commerciales. Lisez [CONTRIBUTING.md](CONTRIBUTING.md) et le [code de conduite](CODE_OF_CONDUCT.md).

## Licences

- **Code** (`index.html`, `style.css`, `script.js`, `outils/`, `.github/`) : [MIT](LICENSE).
- **Contenus** (`textes/`, `docs/`, ce README) : [CC BY-SA 4.0](LICENSE-CONTENUS). Vous pouvez les réutiliser et les adapter en citant « NovaTeur, les contributeurs de NovaTeur » et en partageant vos adaptations sous la même licence.
- **Éléments de tiers** (Three.js, police Inter, personnages 3D) : leur propre licence, détaillée dans [CREDITS.md](CREDITS.md).

## Données fictives

Novaborne, ses produits, ses clients, ses concurrents et toutes les personnes du jeu sont **inventés**. Toute ressemblance avec une entreprise ou une personne réelle serait fortuite. Le jeu ne collecte aucune donnée : la progression reste dans le navigateur du joueur (`localStorage`) et ne quitte l'ordinateur que si le joueur exporte lui-même le CSV.

## Contact

- **Questions, idées, bugs :** ouvrez une *issue* sur https://github.com/Phacquetrimbert-oss/funnelia/issues (publique).
- **Comportement contraire au [code de conduite](CODE_OF_CONDUCT.md) :** utilisez le bouton *Report content* de GitHub (menu « … » du message ou du profil concerné). Le signalement reste privé.

---

## In English

**NovaTeur** is a 3D B2B sales conversion simulator (French and English). As a sales rep at Novaborne, a fictional software company, you move contacts through the funnel: Prospect → Lead → Opportunity → Customer, then retain them. Play online (link above, or [watch the 5-minute demo](https://phacquetrimbert-oss.github.io/funnelia/?demo)) or download the repository and double-click `index.html`: it runs offline, with no server. Switch to English with the **EN** button on the home screen.

Code under the MIT licence, content (`textes/`, `docs/`, README) under CC BY-SA 4.0, third-party assets listed in CREDITS.md. All companies and people in the game are fictional.