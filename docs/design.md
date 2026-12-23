# Le style de Mac Control

Mac Control pilote le Mac : il le garde éveillé, montre ce qui l'empêche de dormir, fait tourner des plugins. Son
style vient de là : **un tableau de bord qu'on lit d'un coup d'œil**, comme un écran de cockpit. Les contrôles restent
ceux de macOS (interrupteurs, menus, feuilles) ; Mac Control pose dessus sa police, ses teintes et un seul signe
fort, le voyant.

Ce que ce document fixe s'applique à la régie (la fenêtre, le panneau, les Réglages) et à tout ce qu'elle dessine
pour les plugins. Un plugin ne choisit ni police ni couleur : il choisit un rôle (§ 7 bis du
[contrat](contrat/1.4.md)), et Mac Control le dessine ainsi.

| Clair | Sombre |
|---|---|
| ![Onglet Mac, clair](design/onglet-mac-clair.png) | ![Onglet Mac, sombre](design/onglet-mac-sombre.png) |

## 1. Les règles

1. **Un seul signe fort : le voyant ambre.** Il veut dire « un état est tenu allumé » (le Mac gardé éveillé), et rien
   d'autre. Aucun bouton, aucun titre, aucune alerte n'est ambre.
2. **Ce qui se clique prend la couleur d'accent de macOS**, celle que l'utilisateur a choisie. Le reste n'est pas
   coloré.
3. **Un seul bouton principal par écran** (`borderedProminent`).
4. **Ni blanc pur, ni crème, ni gris neutre** : des gris froids légèrement bleutés en clair, un graphite bleuté en
   sombre.
5. **B612 partout où Mac Control écrit** ; B612 Mono seulement pour ce qui se tape tel quel (commande, chemin). Les
   contrôles natifs gardent leur rendu système.
6. **Des mots, pas des commandes** : un titre dit ce que l'utilisateur connaît (« Claude Code »), la commande va dessous
   en petit, sur une ligne, coupée au milieu.
7. **Une heure dit ce qu'elle mesure** : « depuis 11:00 », « jusqu'à 18:00 », « Plugin en marche depuis 15:34:54 ».
8. **Le même nom n'apparaît qu'une fois** par écran.

## 2. La police : B612

B612 a été dessinée pour Airbus (2012, Intactile Design et l'ENAC) pour les écrans de cockpit : des formes ouvertes
qui se lisent vite, des chiffres qu'on ne confond pas. Elle va à un outil qui pilote une machine, et elle n'est pas
une police « tendance ». Licence **SIL Open Font License 1.1** (texte dans `Support/Fonts/OFL.txt`) : libre
d'embarquer dans l'app.

| Fichier | Nom PostScript | Rôle |
|---|---|---|
| `B612-Regular.ttf` | `B612-Regular` | tout le texte |
| `B612-Bold.ttf` | `B612-Bold` | titres, état du voyant, titres de section |
| `B612Mono-Regular.ttf` | `B612Mono-Regular` | commandes, chemins, `style: monospace` |

Les fichiers sont dans `Support/Fonts/`, copiés par `scripts/build-app.sh` dans `Contents/Resources/Fonts`, et
enregistrés au lancement (`Typeface.register()`). Hors de l'app, `MAC_CONTROL_FONTS=<dossier>` les désigne.

**Échelle** (`Typography.size`, en points ; B612 est large, d'où un cran sous les tailles macOS) :

| Style | Taille | Usage |
|---|---|---|
| `largeTitle` | 26 | nom du plugin en tête de son onglet |
| `title` | 22 | état du voyant dans la fenêtre |
| `title2` | 18 | titre de feuille (acceptation) |
| `title3` | 15 | état du voyant dans le panneau, `style: title` |
| `body` | 12,5 | texte courant |
| `headline` | 13 | titres de section (gras) |
| `footnote` | 11 | sous-titres de ligne, pied de l'onglet |
| `caption` | 10,5 | commandes (`detail`), notes |

En code : `.font(.b612(.body))`, `.font(.b612(.title, bold: true))`, `.font(.b612Mono(.caption))`.

## 3. Les teintes

Chaque jeton a une valeur en clair et une en sombre ; il suit l'apparence de macOS tout seul (`Palette`, dans
`Sources/MacControl/Theme.swift`). Les valeurs viennent du thème `mac-control` de Druide, le design system commun :
elles se changent là-bas, pas ici.

| Jeton | Clair | Sombre | Usage |
|---|---|---|---|
| `canvas` | `#EEF1F3` | `#14181C` | fond de la fenêtre, des Réglages, des feuilles |
| `surface` | `#F8FAFB` | `#1C2229` | boîte d'une section, lignes des Réglages |
| `sidebar` | `#E4E9ED` | `#101418` | liste de gauche |
| `ink` | `#1A1F24` | `#E6EAEE` | texte |
| `inkSoft` | `#5B6670` | `#93A0AB` | texte secondaire, icônes |
| `hairline` | `#D5DCE2` | `#2A323B` | contour des boîtes, séparateurs |
| `lamp` | `#E89A00` | `#FFB000` | **le voyant seulement** (et la teinte `lamp` du contrat) |
| `alert` | `#C2402F` | `#FF7A68` | ce qui doit être lu avant d'accepter (feuille d'acceptation) |
| accent | système | système | tout ce qui se clique |

Les teintes du contrat (`tint`) : `neutral` → `inkSoft`, `accent` → accent système, `warning` → orange système,
`critical` → rouge système, `lamp` → `lamp`.

## 4. Les composants réutilisables

Dans `Sources/MacControl/Theme.swift` et `Sources/MacControl/Rendering/` ; à reprendre tels quels plutôt que d'en
refaire un.

| Composant | Ce qu'il est | Où |
|---|---|---|
| `Lamp(lit:size:)` | le voyant : ambre avec son halo allumé, anneau vide éteint | `Theme.swift` |
| `SurfaceBox()` | la boîte d'une section : `surface` + contour `hairline`, rayon 8 | `Theme.swift` |
| `IndicatorNode` | le voyant et son état en grand (élément `indicator` du contrat) ; plus petit dans le panneau | `Rendering/Components.swift` |
| `SectionNode` | titre B612 gras, boîte `SurfaceBox`, note dessous | `Rendering/Components.swift` |
| `ListNode` / ligne | titre, sous-titre, `detail` en B612 Mono coupé au milieu, actions en vrais boutons | `Rendering/Components.swift` |
| `StatusLine` | une pastille, un symbole, une phrase, dans la teinte de l'état | `Rendering/Components.swift` |
| `DevelopmentBadge` | « dév », pour un plugin du dossier de développement | `PluginDetail.swift` |
| `ConfirmableButton` | un bouton qui demande confirmation s'il est destructif | `Rendering/Inputs.swift` |

La planche de tous les éléments du contrat, tels que Mac Control les dessine :

| Clair | Sombre |
|---|---|
| ![Composants, clair](design/composants-clair.png) | ![Composants, sombre](design/composants-sombre.png) |

(Sur ces captures, faites hors écran, les boutons principaux et l'interrupteur allumé sortent gris : dans l'app, ils
prennent la couleur d'accent.)

**L'image** (`ImageNode`, `Rendering/ImageNode.swift`, contrat 1.5) : dessinée à sa taille, jamais plus large que la
surface ni plus haute que sa place (112 points dans le panneau, 360 dans l'onglet) ; coins carrés, au rayon des
sections (8) ou en cercle, toujours cernée du filet `hairline` (une image blanche ne se perd pas sur la surface claire).
Tant qu'elle se charge, et si elle est refusée, son texte `alt` tient sa place dans un cadre en pointillés, sans fond
(il ne ressemble pas à un bouton), avec le symbole `photo`, en `inkSoft` : on sait ce qui manque, la page ne saute pas.

| Clair | Sombre |
|---|---|
| ![Images, clair](design/image-clair.png) | ![Images, sombre](design/image-sombre.png) |

**Le groupe de boutons radio** (`RadioGroupNode`, `Rendering/RadioGroupNode.swift`, contrat 1.6) : le `label` au-dessus,
en B612 gras (la question), puis les boutons radio de macOS (clavier et VoiceOver compris), une option sous l'autre
ou côte à côte, le même air sous chacune ; la coche prend la couleur d'accent. Sous une option, son `detail` en B612 `caption`, encre `inkSoft`, comme la note d'une
section. Une option `disabled` ne se coche pas : macOS grise son bouton, son texte passe un cran plus doux mais reste
lisible, et sa phrase dit souvent pourquoi.
Sans `value`, aucun bouton n'est coché. Un bouton radio n'existe jamais seul : un oui/non est un interrupteur
(`toggle`). Dans le panneau, au plus 4 options ; au-delà, un `picker` (un menu).

| | Clair | Sombre |
|---|---|---|
| Onglet | ![Radios, onglet clair](design/radio-onglet-clair.png) | ![Radios, onglet sombre](design/radio-onglet-sombre.png) |
| Panneau | ![Radios, panneau clair](design/radio-panneau-clair.png) | ![Radios, panneau sombre](design/radio-panneau-sombre.png) |

**Les champs de saisie** (`Rendering/Fields.swift`, `Rendering/TextFields.swift`, contrat 1.7) : les contrôles de macOS,
clavier, VoiceOver et couleur d'accent compris, rangés comme les autres (le `label` à gauche, le contrôle à droite).
La **case à cocher** (`toggle` `style: checkbox`) porte son texte à sa droite : un choix parmi d'autres ; l'interrupteur
reste pour un réglage qui agit tout de suite. Le **curseur** écrit sa valeur à droite, en chiffres de même largeur,
encre `inkSoft` ; il ne montre ses graduations que jusqu'à 10 crans (au-delà, une piste lisse qui se cale quand même
sur le pas). Le **compteur** : le nombre, puis − et +. La **date** : le champ date de macOS (style compact : un clic ouvre son
calendrier), avec l'heure en `dateTime`. Le **mot de passe** : des points, un placeholder qui dit quoi faire ; vidé après Retour. La **recherche** :
le cadre des autres champs (coins de 5, filet `hairline`), loupe et croix en `inkSoft`, sans libellé. Le **texte long** : son `label`
au-dessus, un cadre au fond des champs de macOS, cerné du filet, aux coins des champs (5), de `lines` de haut.
Pendant l'envoi, le curseur, le compteur et les deux zones de texte restent utilisables (on ne coupe ni un glissé ni
une frappe) ; le plugin reçoit la dernière valeur.

| | Clair | Sombre |
|---|---|---|
| Onglet | ![Champs, onglet clair](design/champs-onglet-clair.png) | ![Champs, onglet sombre](design/champs-onglet-sombre.png) |
| Panneau | ![Champs, panneau clair](design/champs-panneau-clair.png) | ![Champs, panneau sombre](design/champs-panneau-sombre.png) |

(Captures du plugin d'exemple `Catalogue`, faites hors écran : la case cochée et le curseur sortent gris ; dans l'app,
ils prennent la couleur d'accent.)

**Ce qui se montre** (`Rendering/DisplayNodes.swift`, `Rendering/TableNode.swift`, contrat 1.8). Le lien, la pastille et les lignes
libellé–valeur sont ceux de Druide ; la roue d'attente et la jauge restent celles de macOS. Le **lien** : son texte
en couleur d'accent (ce qui se clique), une petite flèche quand il ouvre le navigateur ; une adresse refusée laisse le
texte en `inkSoft`, sans lien. La **pastille** : B612 `caption` gras, en blanc dans une capsule pleine de la teinte de son
rôle, comme les compteurs de macOS ; `neutral` en encre sur le gris `hairline` ; une seule hauteur (18), un chiffre
seul fait un rond. La **roue d'attente** : la petite roue de
macOS et son texte en `inkSoft` (une attente mesurée reste une barre, `progress`). La **jauge** : l'indicateur de
niveau de macOS, en couleur d'accent, orange (`warning`) puis rouge (`critical`) au seuil, au plus 260 points de large,
son texte dessous comme une barre. Les **lignes libellé–valeur** : les libellés en `inkSoft`, les valeurs en encre sur
une même colonne, sélectionnables, B612 Mono pour un chemin. Le **tableau** : celui de macOS, cerné, une ligne sur
deux teintée, les nombres calés à droite (`align: trailing`), un tiret en `inkSoft` dans une cellule vide ; la ligne
choisie prend la couleur d'accent ; aussi haut
que ses lignes jusqu'à 10, puis il défile dedans. Dans le panneau, il se lit en liste (la première colonne en titre,
les autres dessous en `inkSoft`).

| | Clair | Sombre |
|---|---|---|
| Onglet | ![Montrer, onglet clair](design/montrer-onglet-clair.png) | ![Montrer, onglet sombre](design/montrer-onglet-sombre.png) |
| Panneau | ![Montrer, panneau clair](design/montrer-panneau-clair.png) | ![Montrer, panneau sombre](design/montrer-panneau-sombre.png) |

**Ce qui agit** (`Rendering/ActionNodes.swift`, `Rendering/TokensNode.swift`, `Rendering/ShortcutNode.swift`, contrat
1.9). Le **bouton à menu** : le bouton déroulant de macOS, son symbole et son texte, une ligne `destructive` en rouge
qui demande confirmation. La **liste modifiable** : la combo box de macOS (`NSComboBox`), au plus 260 points comme un
champ. Le **puits de couleur** : celui de macOS (`ColorPicker`, sans transparence), son `#RRGGBB` devant en B612 Mono
`inkSoft` ; dans le panneau, un menu des treize couleurs de macOS, chacune avec sa pastille carrée. Les **étiquettes** :
un champ cerné comme une zone de texte, chaque mot dans une capsule teintée de la couleur d'accent (15 %) avec son ✕
`inkSoft`, le champ « Ajouter » (100 points) à la suite, et un ＋ sans bordure qui déroule les suggestions ; les
capsules passent à la ligne. Le **raccourci** : un bouton cerné qui montre la combinaison en B612 Mono (« ⇧⌘M »),
« Tapez le raccourci… » en `inkSoft` pendant l'écoute, le ✕ pour l'effacer ; une combinaison prise par macOS ou ce qui
manque (« Ajoutez ⌘, ⌃ ou ⌥ ») s'écrit dessous, en `caption` `inkSoft`, derrière un triangle.

| | Clair | Sombre |
|---|---|---|
| Onglet | ![Agir, onglet clair](design/agir-onglet-clair.png) | ![Agir, onglet sombre](design/agir-onglet-sombre.png) |
| Panneau | ![Agir, panneau clair](design/agir-panneau-clair.png) | ![Agir, panneau sombre](design/agir-panneau-sombre.png) |

(Captures hors écran : le puits de couleur y garde un cadre clair en sombre ; dans l'app, il suit l'apparence.)

## 5. Les icônes et le voyant de la barre des menus

- **Les icônes** sont des **SF Symbols** (la bibliothèque d'icônes de macOS ; l'app gratuite « SF Symbols » d'Apple
  les montre avec leur nom). Encre `inkSoft`, au trait dans la liste de gauche. Celles de Mac Control :
  `laptopcomputer` (Mac), `hand.tap` (Compteur), `gearshape` (Réglages), `switch.2` (Mac Control au repos dans la
  barre des menus), `battery.50percent` (sur batterie), `exclamationmark.triangle.fill` (alerte).
- **La barre des menus** montre le symbole du plugin dont l'indicateur l'emporte, ou `switch.2`. Avec la teinte
  `lamp`, le symbole garde la couleur de la barre et **un voyant ambre s'allume dans son coin** : on voit d'un coup
  d'œil que le Mac est tenu éveillé.
- **Pas de logo dessiné** : Mac Control n'a pas d'icône d'app (il vit dans la barre des menus) ; l'icône d'un plugin
  n'est jamais un fichier, il nomme un SF Symbol. L'élément `image` (contrat 1.5) est un **contenu** (capture, QR code,
  avatar), pas une icône.

## 6. Le panneau sous l'icône

![Panneau, clair](design/panneau-clair.png)

Le voyant en tête, en petit ; puis les contrôles du plugin. Le nom du plugin est en tête de sa section : le plugin
ne le répète pas dans son arbre.

Le panneau **ne défile jamais** : il ne montre que les plugins en favori (l'étoile des Réglages, en couleur d'accent,
jamais ambre), chacun dans sa place (10 lignes, 12 éléments : contrat 1.4, § 5 bis). Une section qui ne tient plus
dans l'écran s'affiche repliée : son titre et une ligne qui renvoie à « Ouvrir ». Une image y prend au plus 112 points
de haut (4 lignes).

## 7. Refaire les captures

Les images de ce document sont rendues hors écran à partir des vraies vues (un banc de test jetable, jamais commité,
qui rend `NodeView`, `ControlView` et `PanelView` dans une `NSHostingView`) : Mac Control installé n'est ni quitté ni
relancé. Les refaire après tout changement de style.
