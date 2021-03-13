From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74: 7.4.15 -> 7.4.16
Date: Sat, 13 Mar 2021 10:07:10 +0000
Message-ID: <116158.c798077689@nixpkgs.nixlore.dev>
In-Reply-To: <116158@nixpkgs.nixlore.dev>
References: <116158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116158#issuecomment-798077689
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116158` at 06396124 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pulseeffects

  1 package failed to build (new failures):

- yle-dl <https://gist.github.com/ec60e363dff083f51f8ccc64ee646823>

  17 packages built successfully:

- adminer <https://gist.github.com/1300a551a7b417cdfda692287fb341f5>
- arcanist <https://gist.github.com/1d7f2187e4a30971b3b8f7197f5d65f0>
- engelsystem <https://gist.github.com/c3a1206bccd73de34becc4ba333dce01>
- icingaweb2 <https://gist.github.com/620a12da28e7c1d6d576e6148f953a52>
- libsForQt5.kcachegrind <https://gist.github.com/e94f3c04aa6fbe6b18c6cce584ea8025> (kdeApplications.kcachegrind ,libsForQt515.kcachegrind)
- libsForQt512.kcachegrind <https://gist.github.com/f938ac8be1461b14aa209c1446d1cf53>
- libsForQt514.kcachegrind <https://gist.github.com/e62b9154be928d12825013942b69c781>
- lsp-plugins <https://gist.github.com/62db631dcc8f8a1b7b9ce2072bc21e51>
- matomo <https://gist.github.com/f388648a498ad095dc97d59a1f8a1b27>
- matomo-beta <https://gist.github.com/e9dd8892e21025ce5143049f591ed555>
- nagios <https://gist.github.com/90998ad2c38fc10e3b34c68fd8124cbd>
- nextcloud-news-updater <https://gist.github.com/16e7c40863400f71a0e4331493208b0e>
- phoronix-test-suite <https://gist.github.com/aef5ca24201dc2302a85c6d6f8396e4d>
- php (php74)
- qcachegrind <https://gist.github.com/0b14f27362231f5a7c8a5729999e33a1>
- unit <https://gist.github.com/6e24056c87d41b7f066a49aa7fde25f3>
- wp-cli

--------

Result of `nixpkgs-review pr 116158` at 06396124 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- hhvm
- php74Extensions.pcs
- php74Extensions.pthreads
- php74Extensions.v8
- php74Extensions.v8js
- php74Extensions.zmq
- phpExtensions.pcs
- phpExtensions.pthreads
- phpExtensions.v8
- phpExtensions.v8js
- ...

  111 packages built successfully:

- adminer <https://gist.github.com/1754823262cc66276195eb72473e9f50>
- arcanist <https://gist.github.com/a49d78b5148f690f52967370e50bea83>
- engelsystem <https://gist.github.com/fd9c9cbd232ff3881fa7c55ec8c58f28>
- icingaweb2 <https://gist.github.com/f90e2658919eb33d5f9f60a801122d87>
- libsForQt5.kcachegrind <https://gist.github.com/ea105a401d9646051f4b9f13d56b5cd3> (kdeApplications.kcachegrind ,libsForQt515.kcachegrind)
- libsForQt512.kcachegrind <https://gist.github.com/b44e873ba7544f381276eb59a94c4bec>
- libsForQt514.kcachegrind <https://gist.github.com/42fa93baf4bd3912a344c3a8ae52bef9>
- lsp-plugins <https://gist.github.com/a8e65a656e19050c8326ccf5946e8159>
- matomo <https://gist.github.com/75d68c63e438b784fcab86f56b9e696d>
- matomo-beta <https://gist.github.com/819945d8a98b0e833434142078a6f0aa>
- nagios <https://gist.github.com/cfa7f6161f279566d4768871bc6c8718>
- nextcloud-news-updater <https://gist.github.com/66d70089e3caec8c5ec061c72ee823c6>
- phoronix-test-suite <https://gist.github.com/816ee2abb4d5a889d9dcae8af6f8b525>
- php (php74)
- phpExtensions.apcu <https://gist.github.com/e09341d23d0e17c647f2648864ecb290> (php74Extensions.apcu)
- phpExtensions.apcu_bc <https://gist.github.com/4535bcd0cfc236329c2b3486f1351edd> (php74Extensions.apcu_bc)
- phpExtensions.ast <https://gist.github.com/fbeb534563358054397235b1429536e4> (php74Extensions.ast)
- phpExtensions.bcmath <https://gist.github.com/0353266d3ec3e2ba4162ffdca2870596> (php74Extensions.bcmath)
- phpExtensions.bz2 <https://gist.github.com/e80260d82ebe5564f7c4bbb6298a40df> (php74Extensions.bz2)
- phpExtensions.calendar <https://gist.github.com/1c27110b2d1202b3bbcc3767cc0b1b28> (php74Extensions.calendar)
- phpExtensions.couchbase <https://gist.github.com/4a67e74a4dc0f1aa198e32d79e10c87e> (php74Extensions.couchbase)
- phpExtensions.ctype <https://gist.github.com/c37f257dde3fb6ea50ed24712660d3f8> (php74Extensions.ctype)
- phpExtensions.curl <https://gist.github.com/f5675966941590cea449e09c996d35f5> (php74Extensions.curl)
- phpExtensions.dba <https://gist.github.com/a68be02ccb63d86c83eaf4ba74876b1b> (php74Extensions.dba)
- phpExtensions.dom <https://gist.github.com/8382132ab6445783de1b86dd68f0fda8> (php74Extensions.dom)
- phpExtensions.enchant <https://gist.github.com/f709636e8db36e0f6826e2f232a0497c> (php74Extensions.enchant)
- phpExtensions.event <https://gist.github.com/79c57ab42f59b47b6558b563ef971f21> (php74Extensions.event)
- phpExtensions.exif <https://gist.github.com/20b481e9baea7f082f9641b02aefd9d7> (php74Extensions.exif)
- phpExtensions.ffi <https://gist.github.com/82b84a07f18a95f65e5839ebe2063c37> (php74Extensions.ffi)
- phpExtensions.fileinfo <https://gist.github.com/577dec0503c7ef0082e2e6c12c9df235> (php74Extensions.fileinfo)
- phpExtensions.filter <https://gist.github.com/dddc665e5729376140b88ab4d02d749b> (php74Extensions.filter)
- phpExtensions.ftp <https://gist.github.com/9cf4d6208ca066354dc7edaf2b691a37> (php74Extensions.ftp)
- phpExtensions.gd <https://gist.github.com/7ba8a20e2abe9e4a20cd56e377ceb549> (php74Extensions.gd)
- phpExtensions.gettext <https://gist.github.com/11dbaea98583e8b619cf3721201f36e6> (php74Extensions.gettext)
- phpExtensions.gmp <https://gist.github.com/2d869753666265cef4d4f8a701c12f17> (php74Extensions.gmp)
- phpExtensions.iconv <https://gist.github.com/9a9d0270a5690e6b6c4201854dab0c8b> (php74Extensions.iconv)
- phpExtensions.igbinary <https://gist.github.com/77f662d7ab5ceda9c38cce0eb3948df9> (php74Extensions.igbinary)
- phpExtensions.imagick <https://gist.github.com/876fb4bc6fecdc2bc39d71170ba3174a> (php74Extensions.imagick)
- phpExtensions.imap <https://gist.github.com/59c6f00cd6d7b591c13d2b28a6e36ea9> (php74Extensions.imap)
- phpExtensions.intl <https://gist.github.com/68ba2fe652e2498e07069e065ea3fad3> (php74Extensions.intl)
- phpExtensions.json <https://gist.github.com/7989179347816a8830535c008c8ec37b> (php74Extensions.json)
- phpExtensions.ldap <https://gist.github.com/1a2c951c82d176cb4d2fe51e20aec01f> (php74Extensions.ldap)
- phpExtensions.mailparse <https://gist.github.com/3885d714104e9e6bd26afb4452890edc> (php74Extensions.mailparse)
- phpExtensions.maxminddb <https://gist.github.com/f38aa211c98d177d5da3018fe17035d6> (php74Extensions.maxminddb)
- phpExtensions.mbstring <https://gist.github.com/a44e78a3f6da727171ba139dd31da5e7> (php74Extensions.mbstring)
- phpExtensions.memcached <https://gist.github.com/d901013c46b991c7c3285fbae689189e> (php74Extensions.memcached)
- phpExtensions.mongodb <https://gist.github.com/873b3d9b37066d4df7dd4d405b746f6d> (php74Extensions.mongodb)
- phpExtensions.mysqli <https://gist.github.com/f7fee55342e75932345da4a47e6e3364> (php74Extensions.mysqli)
- phpExtensions.mysqlnd <https://gist.github.com/db638c72cc9ec2e93d0eddea13630117> (php74Extensions.mysqlnd)
- phpExtensions.oci8 <https://gist.github.com/2d76166dcd1ffe106c1c8f71454561d6> (php74Extensions.oci8)
- phpExtensions.opcache <https://gist.github.com/2605c2b6a7bdefe27d99065ddf248c0f> (php74Extensions.opcache)
- phpExtensions.openssl <https://gist.github.com/62595c74a4dc0691e5935e759967730a> (php74Extensions.openssl)
- phpExtensions.pcntl <https://gist.github.com/4d1d8c1fdadbf0980485a2ae6c790f08> (php74Extensions.pcntl)
- phpExtensions.pcov <https://gist.github.com/a5e1cbf4058f3861c084cdfe47328b9e> (php74Extensions.pcov)
- phpExtensions.pdo <https://gist.github.com/6c1f8a02c5e18476d636f2d1f5a3ada9> (php74Extensions.pdo)
- phpExtensions.pdo_dblib <https://gist.github.com/5218dff3c032c00522ff1ce1b83a8633> (php74Extensions.pdo_dblib)
- phpExtensions.pdo_mysql <https://gist.github.com/11a4cf7c9ce5da6df184a0516f6e8bb8> (php74Extensions.pdo_mysql)
- phpExtensions.pdo_oci <https://gist.github.com/3844692f2eafc47afbe05835a6174fb9> (php74Extensions.pdo_oci)
- phpExtensions.pdo_odbc <https://gist.github.com/6e54a40d0a8490674361f8ddb01ec92c> (php74Extensions.pdo_odbc)
- phpExtensions.pdo_pgsql <https://gist.github.com/2a5c9338787670aeb4a397c0e7f01ff1> (php74Extensions.pdo_pgsql)
- phpExtensions.pdo_sqlite <https://gist.github.com/889e2be2c0e6e1aa8fcfd2732cf2501f> (php74Extensions.pdo_sqlite)
- phpExtensions.pdo_sqlsrv <https://gist.github.com/43e3f055e99686e88542b56337bd4e2e> (php74Extensions.pdo_sqlsrv)
- phpExtensions.pgsql <https://gist.github.com/86f7f27595d3e86122a69e223901c623> (php74Extensions.pgsql)
- phpExtensions.php_excel <https://gist.github.com/4fd72b6572a21fd0c8c84d6de36a9550> (php74Extensions.php_excel)
- phpExtensions.pinba <https://gist.github.com/5a8f8d411651e0adbba34ca6b506902f> (php74Extensions.pinba)
- phpExtensions.posix <https://gist.github.com/c7447ae8c2f5034d7d372f3010f0a9a8> (php74Extensions.posix)
- phpExtensions.protobuf <https://gist.github.com/9c6e16f60b905b0aa66568b206cd8158> (php74Extensions.protobuf)
- phpExtensions.pspell <https://gist.github.com/918555a575d9fb9c8c321b6276a36299> (php74Extensions.pspell)
- phpExtensions.rdkafka <https://gist.github.com/da203d27356d541a1b7121a4f3562ac3> (php74Extensions.rdkafka)
- phpExtensions.readline <https://gist.github.com/2bc882fcd147d99b84e1a3d2f75c084b> (php74Extensions.readline)
- phpExtensions.redis <https://gist.github.com/b415a0b6d1e298bd0e55b722d67cdb06> (php74Extensions.redis)
- phpExtensions.session <https://gist.github.com/f7facb0af0184bc0cece7bc2e5fa2172> (php74Extensions.session)
- phpExtensions.shmop <https://gist.github.com/3d218e364cc666a27fbab3d481ef1511> (php74Extensions.shmop)
- phpExtensions.simplexml <https://gist.github.com/4f34ed36e7d961137b00aedfd34c14ee> (php74Extensions.simplexml)
- phpExtensions.smbclient <https://gist.github.com/26bacc65c81cfbb74c5b2a1b136f4da0> (php74Extensions.smbclient)
- phpExtensions.snmp <https://gist.github.com/3ffc6dc8eb9b5f2a4b08849992b593e9> (php74Extensions.snmp)
- phpExtensions.soap <https://gist.github.com/5a70fe3ddf513e9ed57929e166850e6d> (php74Extensions.soap)
- phpExtensions.sockets <https://gist.github.com/e07da5b5408262b1e87f4cb9080024cc> (php74Extensions.sockets)
- phpExtensions.sodium <https://gist.github.com/a00a36c094bf4d4aa5ce458fa06dad79> (php74Extensions.sodium)
- phpExtensions.sqlite3 <https://gist.github.com/a8b2bcf41fe8ba52489ee446a494c8a6> (php74Extensions.sqlite3)
- phpExtensions.sqlsrv <https://gist.github.com/f8f17780689df0b6740981907ece83fe> (php74Extensions.sqlsrv)
- phpExtensions.sysvmsg (php74Extensions.sysvmsg)
- phpExtensions.sysvsem (php74Extensions.sysvsem)
- phpExtensions.sysvshm (php74Extensions.sysvshm)
- phpExtensions.tidy (php74Extensions.tidy)
- phpExtensions.tokenizer (php74Extensions.tokenizer)
- phpExtensions.xdebug (php74Extensions.xdebug)
- phpExtensions.xml (php74Extensions.xml)
- phpExtensions.xmlreader (php74Extensions.xmlreader)
- phpExtensions.xmlrpc (php74Extensions.xmlrpc)
- phpExtensions.xmlwriter (php74Extensions.xmlwriter)
- phpExtensions.xsl (php74Extensions.xsl)
- phpExtensions.yaml (php74Extensions.yaml)
- phpExtensions.zend_test (php74Extensions.zend_test)
- phpExtensions.zip (php74Extensions.zip)
- phpExtensions.zlib (php74Extensions.zlib)
- phpPackages.box (php74Packages.box)
- phpPackages.composer (php74Packages.composer)
- phpPackages.composer2 (php74Packages.composer2)
- phpPackages.php-cs-fixer (php74Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php74Packages.php-parallel-lint)
- phpPackages.phpcbf (php74Packages.phpcbf)
- phpPackages.phpcs (php74Packages.phpcs)
- phpPackages.phpmd (php74Packages.phpmd)
- phpPackages.phpstan (php74Packages.phpstan)
- phpPackages.psalm (php74Packages.psalm)
- pulseeffects
- qcachegrind
- unit
- wp-cli
- yle-dl
