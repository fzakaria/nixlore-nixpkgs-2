From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: 8.1.1 -> 8.1.2
Date: Tue, 25 Jan 2022 14:59:38 +0000
Message-ID: <156179.c1021272817@nixpkgs.nixlore.dev>
In-Reply-To: <156179@nixpkgs.nixlore.dev>
References: <156179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156179#issuecomment-1021272817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 156179` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- php81Extensions.apcu_bc
- php81Extensions.php_excel

  3 packages failed to build and already failed to build on hydra master:

- php81Extensions.pdo_sqlsrv: log was empty
- php81Extensions.sqlsrv: log was empty
- php81Packages.php-parallel-lint: log was empty

92 packages built:

- php81
- php81Extensions.amqp
- php81Extensions.apcu
- php81Extensions.ast
- php81Extensions.bcmath
- php81Extensions.bz2
- php81Extensions.calendar
- php81Extensions.couchbase
- php81Extensions.ctype
- php81Extensions.curl
- php81Extensions.dba
- php81Extensions.dom
- php81Extensions.enchant
- php81Extensions.event
- php81Extensions.exif
- php81Extensions.ffi
- php81Extensions.fileinfo
- php81Extensions.filter
- php81Extensions.ftp
- php81Extensions.gd
- php81Extensions.gettext
- php81Extensions.gmp
- php81Extensions.gnupg
- php81Extensions.iconv
- php81Extensions.igbinary
- php81Extensions.imagick
- php81Extensions.imap
- php81Extensions.intl
- php81Extensions.ldap
- php81Extensions.mailparse
- php81Extensions.maxminddb
- php81Extensions.mbstring
- php81Extensions.memcached
- php81Extensions.mongodb
- php81Extensions.mysqli
- php81Extensions.mysqlnd
- php81Extensions.oci8
- php81Extensions.opcache
- php81Extensions.openssl
- php81Extensions.pcntl
- php81Extensions.pcov
- php81Extensions.pdlib
- php81Extensions.pdo
- php81Extensions.pdo_dblib
- php81Extensions.pdo_mysql
- php81Extensions.pdo_oci
- php81Extensions.pdo_odbc
- php81Extensions.pdo_pgsql
- php81Extensions.pdo_sqlite
- php81Extensions.pgsql
- php81Extensions.pinba
- php81Extensions.posix
- php81Extensions.protobuf
- php81Extensions.pspell
- php81Extensions.rdkafka
- php81Extensions.readline
- php81Extensions.redis
- php81Extensions.session
- php81Extensions.shmop
- php81Extensions.simplexml
- php81Extensions.smbclient
- php81Extensions.snmp
- php81Extensions.snuffleupagus
- php81Extensions.soap
- php81Extensions.sockets
- php81Extensions.sodium
- php81Extensions.sqlite3
- php81Extensions.swoole
- php81Extensions.sysvmsg
- php81Extensions.sysvsem
- php81Extensions.sysvshm
- php81Extensions.tidy
- php81Extensions.tokenizer
- php81Extensions.xdebug
- php81Extensions.xml
- php81Extensions.xmlreader
- php81Extensions.xmlwriter
- php81Extensions.xsl
- php81Extensions.yaml
- php81Extensions.zend_test
- php81Extensions.zip
- php81Extensions.zlib
- php81Packages.box
- php81Packages.composer
- php81Packages.deployer
- php81Packages.php-cs-fixer
- php81Packages.phpcbf
- php81Packages.phpcs
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psalm
- php81Packages.psysh
