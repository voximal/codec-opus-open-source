# -*- autoconf -*-
#
# codec-opus-open-source : module Opus pour Asterisk, construit en dehors
# de l'arbre source d'Asterisk (pas de recompilation ni de patch d'Asterisk).
#
# This program is free software, distributed under the terms of
# the GNU General Public License Version 2. See the LICENSE file
# at the top of the source tree.

AC_INIT([codec-opus-open-source], [0.0.1],
        [https://github.com/voximal/codec-opus-open-source/issues])
AC_CONFIG_SRCDIR([codecs/codec_opus_open_source.c])
AC_CONFIG_AUX_DIR([build-aux])
AC_CONFIG_MACRO_DIR([m4])
AC_CONFIG_FILES([Makefile])
AM_INIT_AUTOMAKE([foreign subdir-objects])

# ---------------------------------------------------------------------------
# Compilateur C et libtool
# ---------------------------------------------------------------------------
AC_PROG_CC
AM_PROG_CC_C_O

# Le module est une bibliothèque partagée de type « module » :
# sans préfixe lib, sans version, sans bibliothèque statique.
# libtool ajoute -fPIC automatiquement pour ce type de bibliothèque.
LT_INIT([disable-static])

# ---------------------------------------------------------------------------
# Emplacement des en-têtes Asterisk
# ---------------------------------------------------------------------------
AC_ARG_WITH([asterisk-includes],
    AS_HELP_STRING([--with-asterisk-includes=DIR],
        [répertoire des en-têtes Asterisk (doit contenir asterisk.h et asterisk/module.h)]),
    [asterisk_includes="$withval"],
    [
        # Par défaut : essayer les emplacements classiques.
        for d in /usr/include /usr/local/include; do
            if test -f "$d/asterisk.h" && test -f "$d/asterisk/module.h"; then
                asterisk_includes="$d"
                break
            fi
        done
        if test -z "$asterisk_includes"; then
            AC_MSG_ERROR([en-têtes Asterisk introuvables : installez le paquet asterisk-dev, ou passez --with-asterisk-includes=DIR (DIR contenant asterisk.h et asterisk/module.h)])
        fi
    ])
asterisk_includes="${asterisk_includes%/}"

for h in asterisk.h asterisk/module.h; do
    if test ! -f "$asterisk_includes/$h"; then
        AC_MSG_ERROR([en-tête Asterisk manquant : $asterisk_includes/$h (vérifiez --with-asterisk-includes)])
    fi
done

# autoconfig.h et buildopts.h sont générés par le ./configure d'Asterisk ;
# ils sont indispensables pour compiler un module en dehors de l'arbre.
for h in asterisk/autoconfig.h asterisk/buildopts.h; do
    if test ! -f "$asterisk_includes/$h"; then
        AC_MSG_ERROR([$asterisk_includes/$h manquant : cet arbre Asterisk n'a pas encore été configuré. Exécutez './configure' dans l'arbre Asterisk (sans make), ou utilisez les en-têtes d'un paquet (asterisk-dev) ou d'une 'make install' complète d'Asterisk])
    fi
done

ASTERISK_CFLAGS="-I\"$asterisk_includes\""
AC_SUBST([ASTERISK_CFLAGS])

# ---------------------------------------------------------------------------
# Répertoire d'installation des modules
# ---------------------------------------------------------------------------
AC_ARG_WITH([asterisk-modules-dir],
    AS_HELP_STRING([--with-asterisk-modules-dir=DIR],
        [répertoire d'installation des modules Asterisk (défaut : déduit de --with-asterisk-includes, sinon \${libdir}/asterisk/modules)]),
    [modules_dir="$withval"],
    [
        case "$asterisk_includes" in
            */include)
                # Les includes sont sous <prefix>/include : le préfixe
                # d'Asterisk est le répertoire parent, ses modules sont
                # dans <prefix>/lib/asterisk/modules.
                modules_dir="`dirname "$asterisk_includes"`/lib/asterisk/modules"
                ;;
            *)
                modules_dir='${libdir}/asterisk/modules'
                ;;
        esac
    ])
modules_dir="${modules_dir%/}"
AC_SUBST([modules_dir])

# ---------------------------------------------------------------------------
# Bibliothèque Opus
# ---------------------------------------------------------------------------
AC_ARG_WITH([opus],
    AS_HELP_STRING([--with-opus=DIR],
        [préfixe de l'installation Opus (DIR/include/opus/opus.h, DIR/lib/libopus) — utilisé en repli si pkg-config ne trouve pas opus]),
    [opus_prefix="$withval"])

have_opus=no

if test -n "$opus_prefix"; then
    # Emplacement fourni explicitement : vérifier l'en-tête opus.h.
    if test -f "$opus_prefix/include/opus/opus.h"; then
        OPUS_CFLAGS="-I\"$opus_prefix/include\""
        OPUS_LIBS="-L\"$opus_prefix/lib\" -lopus"
        have_opus=yes
    fi
else
    # Détection via pkg-config (paquets libopus-dev, etc.).
    PKG_PROG_PKG_CONFIG
    if test -n "$PKG_CONFIG"; then
        PKG_CHECK_MODULES([OPUS], [opus], [have_opus=yes], [have_opus=no])
        if test "$have_opus" = yes; then
            # opus.pc fournit -I<prefix>/include/opus (pour #include <opus.h>) ;
            # le module inclut <opus/opus.h>, il faut donc le répertoire parent.
            opus_includedir=`"$PKG_CONFIG" --variable=includedir opus`
            OPUS_CFLAGS="-I\"$opus_includedir\""
            OPUS_LIBS=`"$PKG_CONFIG" --libs opus`
        fi
    fi
fi

if test "$have_opus" != yes; then
    AC_MSG_ERROR([bibliothèque Opus introuvable : installez le paquet de développement (libopus-dev sur Debian/Ubuntu), ou passez --with-opus=/prefix/opus])
fi
AC_SUBST([OPUS_CFLAGS])
AC_SUBST([OPUS_LIBS])

AC_OUTPUT

echo
echo "Résumé de la configuration :"
echo "  En-têtes Asterisk   : $asterisk_includes"
echo "  Rép. des modules    : $modules_dir"
echo "  Opus CFLAGS         : $OPUS_CFLAGS"
echo "  Opus LIBS           : $OPUS_LIBS"
