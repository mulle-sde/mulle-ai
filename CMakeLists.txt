cmake_minimum_required( VERSION 3.13...99.99)

project( mulle-ai VERSION 4.5.1 LANGUAGES NONE)

set( TEMPLATES
README.md)


set( LIBRARY_SCRIPTS
src/mulle-ai-config.sh
)


set( SCRIPTS
mulle-ai
mulle-ai-api-toc
mulle-ai-bash-completion
mulle-ai-commit
mulle-ai-howto-bundle
mulle-ai-howto-refresh
mulle-ai-project-version
mulle-ai-untracked-files
)


INSTALL( FILES ${SCRIPTS}
PERMISSIONS OWNER_EXECUTE OWNER_WRITE OWNER_READ
            GROUP_EXECUTE GROUP_READ
            WORLD_EXECUTE WORLD_READ
DESTINATION "bin")

INSTALL( FILES ${LIBRARY_SCRIPTS}
PERMISSIONS OWNER_EXECUTE OWNER_WRITE OWNER_READ
            GROUP_EXECUTE GROUP_READ
            WORLD_EXECUTE WORLD_READ
DESTINATION "libexec/mulle-ai")

INSTALL( FILES ${TEMPLATES}
PERMISSIONS OWNER_WRITE OWNER_READ
            GROUP_READ
            WORLD_READ
DESTINATION "share/mulle-ai")

######
#
# must be after CPACK_PACKAGE_VERSION
include( CMakePackage.cmake)
include( CPack)
