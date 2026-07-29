# -- Formula Info --
# If you don't have this file, there will be no homebrew
# formula operations.
#
PROJECT="mulle-ai"      # your project/repository name
DESC="AI helpers for repository workflows"
LANGUAGE="bash"                # c,cpp, objc, bash ...
# NAME="${PROJECT}"        # formula filename without .rb extension

DEPENDENCIES='${MULLE_NAT_TAP}mulle-bashfunctions
${MULLE_SDE_TAP}mulle-sde'



DEBIAN_DEPENDENCIES="mulle-bashfunctions (>= 6.0.0), mulle-sde"
