From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFP: filestash - web-based file manager
Date: Mon, 18 Apr 2022 20:50:43 +0000
Message-ID: <169231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169231
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Dropbox-like file manager that let you manage your data anywhere it is located:
[FTP](https://www.filestash.app/ftp-client.html) • FTPS • [SFTP](https://www.filestash.app/ssh-file-transfer.html) • [WebDAV](https://www.filestash.app/webdav-client.html) • Git • [S3](https://www.filestash.app/s3-browser.html) • [LDAP](https://www.filestash.app/ldap-browser.html) • Mysql
CardDAV • CalDAV • Backblaze B2 • [Minio](https://www.filestash.app/s3-browser.html)
Dropbox • Google Drive

Technically it's a go-app with an nodejs/webpack/react-based frontend and quite a few external dependencies. See dockerfile at https://github.com/mickael-kerjean/filestash/blob/master/docker/Dockerfile

**Metadata**

* homepage URL: https://www.filestash.app/
* source URL: https://github.com/mickael-kerjean/filestash
* license: AGPLv3
* platforms: unix, linux, darwin,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169231
