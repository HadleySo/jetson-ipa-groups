# Nvidia Jetson - IPA User Group

When starting a desktop shell on Nvidia Jetson systems, the Wayland window 
system is used. The following groups are required to start Wayland:

- `audio`
- `video`
- `weston-launch`

Users from LDAP or other directory systems may not have the required groups. 
The `ipa-local-group.sh` script will add users to the above local groups. 
Modify the PAM config file `/etc/pam.d/common-account` to modify local 
groups after auth.

The script does not check LDAP or user directories for permissions, it is 
assumed that users that successfully auth should have windowing permissions.  