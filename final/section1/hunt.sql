-- Identify SUID binaries
SELECT * FROM suid_bin ORDER BY path;

-- Identify authorized SSH keys
SELECT users.username, authorized_keys.algorithm,
       authorized_keys.key_file
FROM users JOIN authorized_keys USING (uid)
ORDER BY users.username, authorized_keys.key_file;

-- Monitor critical system file integrity
SELECT path, sha256 FROM hash
WHERE path IN ('/etc/passwd', '/etc/shadow', '/etc/sudoers')
ORDER BY path;

-- Identify loaded kernel modules
SELECT * FROM kernel_modules ORDER BY name;

-- Identify local user accounts
SELECT * FROM users ORDER BY uid;
