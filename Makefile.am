# -*- makefile -*-
#
# codec-opus-open-source: Opus codec module for Asterisk, built outside of
# the Asterisk source tree (no Asterisk recompile, no source patching).
#
# This program is free software, distributed under the terms of
# the GNU General Public License Version 2. See the LICENSE file
# at the top of the source tree.

ACLOCAL_AMFLAGS = -I m4

# Asterisk and Opus include flags (detected by configure).
AM_CPPFLAGS = @ASTERISK_CFLAGS@ @OPUS_CFLAGS@
AM_CFLAGS = -Wall
# Do not pass this project's -DPACKAGE* defines: they would redefine the
# PACKAGE_* macros already defined by asterisk/autoconfig.h (Asterisk-generated).
DEFS =
# Shared library of type "module": no lib prefix, no version.
AM_LDFLAGS = -module -avoid-version

# Asterisk module install directory.
moddir = @modules_dir@

# The module is a "module"-type shared library installed into the Asterisk
# module directory (hence the .so has no lib prefix).
mod_LTLIBRARIES = codec_opus_open_source.la

codec_opus_open_source_la_SOURCES = codecs/codec_opus_open_source.c
# Macros required by asterisk/module.h to register the module.
codec_opus_open_source_la_CFLAGS = \
	-DAST_MODULE=\"codec_opus_open_source\" \
	-DAST_MODULE_SELF_SYM=__internal_codec_opus_open_source_self
codec_opus_open_source_la_LIBADD = @OPUS_LIBS@

# Keep only the .so in the module directory (no .la).
install-data-hook:
	rm -f "${DESTDIR}${moddir}"/*.la

# Since the .la is removed at install time, libtool can no longer remove the
# .so during 'make uninstall': do it explicitly (DESTDIR-aware).
uninstall: uninstall-opus
uninstall-opus:
	rm -f "${DESTDIR}${moddir}"/codec_opus_open_source.so

EXTRA_DIST = Makefile.legacy asterisk.patch codecs/ex_opus.h
