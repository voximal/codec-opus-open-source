#!/bin/sh
#
# codec-opus-open-source
#
# This script is free software, distributed under the terms of
# the GNU General Public License Version 2. See the LICENSE file
# at the top of the source tree.
#
# Regenerate the autotools files (configure, Makefile.in, etc.):
#   ./bootstrap.sh          (equivalent of: autoreconf -fi)

set -e

autoreconf -fi
rm -Rf autom4te*.cache
