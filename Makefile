ifeq ($(PUPPET_PATH),)
PUPPET_PATH := ../puppet/
else
PUPPET_PATH := $(PUPPET_PATH)/
endif

# This is a helper for infra
update-puppet:
	OLD_COMMIT=$$(grep scripts_rev $(PUPPET_PATH)/dist/pr_assign/manifests/init.pp | cut -d"'" -f2 | head -n1); \
	NEW_COMMIT=$$(git rev-parse HEAD); \
	sed -i -e "/.scripts_rev = /s/$${OLD_COMMIT}/$${NEW_COMMIT}/" $(PUPPET_PATH)/dist/pr_assign/manifests/init.pp; \
	{ printf "pr_assign: update\n\n" ; git shortlog $${OLD_COMMIT}..$${NEW_COMMIT} ; } | git -C $(PUPPET_PATH) commit --signoff dist/pr_assign/manifests/init.pp -F -;
