From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mariadb: 10.11.4, 10.10.5, 10.6.14, 10.5.21 & 10.4.30
Date: Thu, 29 Jun 2023 06:20:49 +0000
Message-ID: <236845.c1612489743@nixpkgs.nixlore.dev>
In-Reply-To: <236845@nixpkgs.nixlore.dev>
References: <236845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236845#issuecomment-1612489743
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236845` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- calligra
- cqrlog
- lua54Packages.luadbi-mysql
- mariadb_104
- mariadb_104.man
- trojita
- unixODBCDrivers.mysql

  91 packages failed to build:

- amarok (amarok-kf5)
- amarok.doc (amarok-kf5.doc)
- automysqlbackup
- diesel-cli
- digikam
- kmymoney
- libsForQt5.akonadi (plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-calendar-tools.dev (plasma5Packages.akonadi-calendar-tools.dev)
- libsForQt5.akonadi-calendar.dev (plasma5Packages.akonadi-calendar.dev)
- libsForQt5.akonadi-contacts (plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-contacts.dev (plasma5Packages.akonadi-contacts.dev)
- libsForQt5.akonadi-import-wizard (plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-import-wizard.dev (plasma5Packages.akonadi-import-wizard.dev)
- libsForQt5.akonadi-mime (plasma5Packages.akonadi-mime)
- libsForQt5.akonadi-mime.dev (plasma5Packages.akonadi-mime.dev)
- libsForQt5.akonadi-notes (plasma5Packages.akonadi-notes)
- libsForQt5.akonadi-notes.dev (plasma5Packages.akonadi-notes.dev)
- libsForQt5.akonadi-search (plasma5Packages.akonadi-search)
- libsForQt5.akonadi-search.dev (plasma5Packages.akonadi-search.dev)
- libsForQt5.akonadi.dev (plasma5Packages.akonadi.dev)
- libsForQt5.akonadiconsole (plasma5Packages.akonadiconsole)
- libsForQt5.akregator (plasma5Packages.akregator)
- libsForQt5.akregator.dev (plasma5Packages.akregator.dev)
- libsForQt5.calendarsupport (plasma5Packages.calendarsupport)
- libsForQt5.calendarsupport.dev (plasma5Packages.calendarsupport.dev)
- libsForQt5.eventviews (plasma5Packages.eventviews)
- libsForQt5.eventviews.dev (plasma5Packages.eventviews.dev)
- libsForQt5.incidenceeditor (plasma5Packages.incidenceeditor)
- libsForQt5.incidenceeditor.dev (plasma5Packages.incidenceeditor.dev)
- libsForQt5.kaddressbook (plasma5Packages.kaddressbook)
- libsForQt5.kalarm (plasma5Packages.kalarm)
- libsForQt5.kalendar (plasma5Packages.kalendar)
- libsForQt5.kdepim-addons (plasma5Packages.kdepim-addons)
- libsForQt5.kdepim-runtime (plasma5Packages.kdepim-runtime)
- libsForQt5.kgpg (plasma5Packages.kgpg)
- libsForQt5.kmail (plasma5Packages.kmail)
- libsForQt5.kmail-account-wizard (plasma5Packages.kmail-account-wizard)
- libsForQt5.kmail.doc (plasma5Packages.kmail.doc)
- libsForQt5.kmailtransport (plasma5Packages.kmailtransport)
- libsForQt5.kmailtransport.dev (plasma5Packages.kmailtransport.dev)
- libsForQt5.knotes (plasma5Packages.knotes)
- libsForQt5.kontact (plasma5Packages.kontact)
- libsForQt5.korganizer (plasma5Packages.korganizer)
- libsForQt5.libgravatar (plasma5Packages.libgravatar)
- libsForQt5.libgravatar.dev (plasma5Packages.libgravatar.dev)
- libsForQt5.libkdepim (plasma5Packages.libkdepim)
- libsForQt5.libksieve (plasma5Packages.libksieve)
- libsForQt5.libksieve.dev (plasma5Packages.libksieve.dev)
- libsForQt5.mailcommon (plasma5Packages.mailcommon)
- libsForQt5.mailcommon.dev (plasma5Packages.mailcommon.dev)
- libsForQt5.mailimporter (plasma5Packages.mailimporter)
- libsForQt5.mauikit-calendar (plasma5Packages.mauikit-calendar)
- libsForQt5.mbox-importer (plasma5Packages.mbox-importer)
- libsForQt5.messagelib (plasma5Packages.messagelib)
- libsForQt5.messagelib.dev (plasma5Packages.messagelib.dev)
- libsForQt5.pim-data-exporter (plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (plasma5Packages.pimcommon)
- libsForQt5.pimcommon.dev (plasma5Packages.pimcommon.dev)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libsForQt5.zanshin (plasma5Packages.zanshin)
- lua51Packages.luadbi-mysql
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- lua53Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- mariadb (mariadb_1011)
- mariadb-embedded
- mariadb-embedded.man
- mariadb.man (mariadb_1011.man)
- mariadb_1010
- mariadb_1010.man
- mariadb_105
- mariadb_105.man
- mariadb_106
- mariadb_106.man
- maui-shell
- nanomq
- pam_mysql
- perl534Packages.MySQLDiff
- perl534Packages.MySQLDiff.devdoc
- perl536Packages.MySQLDiff
- perl536Packages.MySQLDiff.devdoc
- sbclPackages.cl-mysql
- sbclPackages.dbd-mysql
- shmig
- snipe-it
- sogo
- sope
- zoneminder

Edit: please ignore those results my internet connection was whonky which caused build failures.
