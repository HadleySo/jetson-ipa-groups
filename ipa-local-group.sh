#!/bin/bash
# /usr/local/bin/ipa-local-group.sh
# Adds the IPA user to local groups

# Add to /etc/pam.d/common-account
# account optional pam_exec.so /usr/local/bin/ipa-local-group.sh


# List of local groups to ensure membership in
TARGROUPS=(audio video weston-launch)

# PAM passes the username in $PAM_USER
USER="$PAM_USER"

# Skip system accounts
if [[ "$USER" == "root" ]] || [[ "$USER" == "administrator" ]] || [[ "$USER" =~ ^(nobody|daemon)$ ]]; then
    exit 0
fi

for TAR in "${TARGROUPS[@]}"; do
    if ! id -nG "$USER" | grep -qw "$TAR"; then
        /usr/sbin/usermod -aG "$TAR" "$USER"
        logger "PAM_EXEC: Added $USER to $TAR group on $(hostname)"
    fi
done

exit 

# chmod 740 /usr/local/bin/ipa-local-group.sh
