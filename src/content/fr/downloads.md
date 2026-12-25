---
title: Téléchargements
description: Téléchargez les images ISO « Légère (hors-ligne) » et « Minimale (en-ligne) » de BlackArch Linux, vérifiez leurs sommes de contrôle, trouvez un miroir ou ajoutez le dépôt BlackArch à une installation Arch Linux existante.
pageClass: wide
outline: false
translated: true
---

<script setup>
import MirrorList from '@/components/MirrorList.vue'
import IsoCards from '@/components/IsoCards.vue'
</script>

# Téléchargements

Vous trouverez ici les liens de téléchargement officiels de BlackArch Linux ainsi que les instructions d'installation.

## ISO

La liste suivante répertorie les images ISO officielles de BlackArch (versions « Légère (hors-ligne) » et « Minimale (en-ligne) »). Vous pouvez graver ces images sur des DVD et des clés USB.

L'ISO « Légère (hors-ligne) » contient un système BlackArch Linux fonctionnel avec <a href="https://github.com/BlackArch/blackarch-iso/blob/master/slim-iso/packages.x86_64">un ensemble sélectionné d'outils courants et connus ainsi que des utilitaires système</a> destinés aux tests d'intrusion. L'ISO « Minimale (en-ligne) » est une image légère permettant de démarrer des machines avec <a href="https://github.com/BlackArch/blackarch-iso/blob/master/netinstall-iso/packages.x86_64">un ensemble minimal de paquets</a>.

Si possible, essayez d'utiliser un serveur miroir proche de chez vous pour télécharger les fichiers ISO. Vous trouverez ci-dessous une <a href="#official-blackarch-linux-mirror-sites">liste de serveurs miroirs</a>.

<IsoCards />

::: tip Vérifiez votre téléchargement
Comparez la somme de contrôle du fichier que vous avez téléchargé avec celle figurant sur sa fiche, par exemple :

```bash
$ sha256sum blackarch-linux-slim-2023.05.01-x86_64.iso
```

:::

::: danger N'utilisez pas UNetBootIn
N'utilisez pas UNetBootIn pour graver des fichiers ISO sur des clés USB. UNetBootIn modifie la configuration du chargeur d'amorçage, ce qui n'est pas recommandé.
:::

Vous pouvez utiliser cette commande à la place (où /dev/sdX correspond à votre clé USB et fichier.iso à une image ISO de BlackArch) :

```bash{4}
# Exemple d'écriture d'une image
$ sudo dd bs=512M status=progress if=fichier.iso of=/dev/sdX
```

::: tip Authentifiants par défaut
Les authentifiants par défaut pour tous ces ISO sont : `root:blackarch`
:::

## Installation par-dessus ArchLinux

BlackArch Linux est compatible avec les installations Arch existantes ou standard. Il fait office de dépôt utilisateur non officiel. Vous trouverez ci-dessous les instructions pour installer BlackArch de cette manière.

```bash
# Exécutez https://blackarch.org/strap.sh en tant qu'administrateur et suivez les instructions.

# Télécharger le script
$ curl -O https://blackarch.org/strap.sh

# Vérifier la somme de contrôle SHA-256
$ echo dc0737cc75d64d03e9ec2212f989f17cdcf0162c2db5980e256093e293abfb8b strap.sh | sha256sum -c

# Activer le bit d'exécution
$ chmod +x strap.sh

# Exécutez strap.sh
$ sudo ./strap.sh

# Activez multilib en suivant les instructions disponibles à l'adresse https://wiki.archlinux.org/index.php/Official_repositories#Enabling_multilib, puis exécutez la commande suivante :
$ sudo pacman -Syu
```

Vous pouvez désormais installer des outils à partir du dépôt blackarch.

```bash
# Pour afficher la liste de tous les outils disponibles, exécutez la commande suivante :
$ sudo pacman -Sgg | grep blackarch | cut -d' ' -f2 | sort -u

# Pour installer une catégorie d'outils, exécutez la commande suivante :
$ sudo pacman -S blackarch-<catégorie>

# Pour afficher les catégories de BlackArch, exécutez la commande suivante :
$ sudo pacman -Sg | grep blackarch

# Pour rechercher un paquet spécifique, exécutez la commande suivante :
$ pacman -Ss <nom_paquet>

# Remarque : il peut être nécessaire de remplacer certains paquets lors de l'installation des outils BlackArch. Si
# vous rencontrez des erreurs du type « failed to commit transaction », utilisez les options --needed et --overwrite
# Par exemple :
$ sudo pacman -Syyu --needed --overwrite='*' <paquet_souhaité>
```

La liste complète des outils du dépôt BlackArch Linux est disponible [ici](./tools).

## Installation à partir de l'image ISO « Minimale (en-ligne) »

Vous pouvez installer BlackArch Linux (paquets ET environnement) à l'aide du support « Minimale (en-ligne) ».

```bash
# Lancez le programme et suivez les instructions

$ sudo blackarch-install
```

Si vous avez besoin d'être guidé étape par étape, veuillez consulter le tutoriel [Installation de BlackArch](./install).

## Installation à partir de l'ISO « Légère (hors-ligne) »

Vous pouvez installer BlackArch Linux à l'aide du support « Légère (hors-ligne) », qui intègre un programme d'installation graphique. Il vous suffit de double-cliquer sur l'icône « Install BlackArch » située sur le bureau. Suivez ensuite les instructions affichées dans le programme d'installation graphique.

## Docker

Les images officielles de BlackArch sont publiées sur Docker Hub sous le nom <a href="https://hub.docker.com/r/blackarchlinux/blackarch">blackarchlinux/blackarch</a>. Elles sont recompilées chaque semaine à partir du dépôt <a href="https://github.com/BlackArch/blackarch-docker">blackarch-docker</a>.

```bash
# Téléchargez l'image et lancez un shell

$ docker pull blackarchlinux/blackarch
$ docker run -it blackarchlinux/blackarch

# BlackArch est une distribution à mises à jour continues : effectuez une mise à jour avant d'installer des outils

$ pacman -Syu
```

Étiquettes (tags) disponibles : `latest`, `base`, `base-devel` et `novnc`.

::: warning image novnc
L'image `novnc` doit être lancée avec l'option `--security-opt seccomp=unconfined`, sinon elle échoue.
:::

## ARM

BlackArch est compatible avec Arch Linux ARM. Il prend en charge toutes les plateformes Aarch64 répertoriées <a href="http://archlinuxarm.org/platforms">ici</a>.

Pour installer BlackArch sur une plateforme ARM, suivez les instructions d'installation correspondant à votre appareil sur <a href="http://archlinuxarm.org">archlinuxarm.org</a> et installez BlackArch <a href="https://blackarch.org/downloads.html#install-repo">en tant que dépôt utilisateur non officiel</a>. Nous publierons prochainement des versions adaptées des images Arch Linux pour ARM avec les paquets BlackArch préinstallés.

<MirrorList />

