# -*- makefile -*-
#
# codec-opus-open-source : module Opus pour Asterisk, construit en dehors
# de l'arbre source d'Asterisk (pas de recompilation ni de patch d'Asterisk).
#
# This program is free software, distributed under the terms of
# the GNU General Public License Version 2. See the LICENSE file
# at the top of the source tree.

ACLOCAL_AMFLAGS = -I m4

# Includes Asterisk et Opus (détectés par configure).
AM_CPPFLAGS = @ASTERISK_CFLAGS@ @OPUS_CFLAGS@
AM_CFLAGS = -Wall
# Ne pas passer les -DPACKAGE* de ce projet : ils redéfiniraient les macros
# PACKAGE_* déjà définies par asterisk/autoconfig.h (généré par Asterisk).
DEFS =
# Bibliothèque partagée de type « module » : sans préfixe lib, sans version.
AM_LDFLAGS = -module -avoid-version

# Répertoire d'installation des modules Asterisk.
moddir = @modules_dir@

# Le module est une bibliothèque partagée « module » installée dans le
# répertoire des modules d'Asterisk (le .so est donc sans préfixe lib).
mod_LTLIBRARIES = codec_opus_open_source.la

codec_opus_open_source_la_SOURCES = codecs/codec_opus_open_source.c
# Macros exigées par asterisk/module.h pour enregistrer le module.
codec_opus_open_source_la_CFLAGS = \
	-DAST_MODULE=\"codec_opus_open_source\" \
	-DAST_MODULE_SELF_SYM=__internal_codec_opus_open_source_self
codec_opus_open_source_la_LIBADD = @OPUS_LIBS@

# Ne conserver que le .so dans le répertoire des modules (pas de .la).
install-data-hook:
	rm -f "${DESTDIR}${moddir}"/*.la

# Le .la ayant été retiré à l'installation, libtool ne peut plus supprimer
# le .so lors de 'make uninstall' : on le fait explicitement (DESTDIR géré).
uninstall: uninstall-opus
uninstall-opus:
	rm -f "${DESTDIR}${moddir}"/codec_opus_open_source.so

EXTRA_DIST = Makefile.legacy asterisk.patch enable_native_plc.patch \
	codecs/ex_opus.h include/asterisk/opus.h
