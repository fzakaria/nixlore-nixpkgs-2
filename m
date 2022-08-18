From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.05] mariadb: 10.8.4, 10.7.5, 10.6.9, 10.5.17 and 10.4.26
Date: Thu, 18 Aug 2022 20:10:34 +0000
Message-ID: <187160.c1219912818@nixpkgs.nixlore.dev>
In-Reply-To: <187160@nixpkgs.nixlore.dev>
References: <187160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187160#issuecomment-1219912818
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 187160` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  73 packages marked as broken and skipped:

- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-calendar-tools
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadi-mime
- libsForQt512.akonadi-notes
- libsForQt512.akonadi-search
- libsForQt512.akonadiconsole
- libsForQt512.akregator
- libsForQt512.calendarsupport
- libsForQt512.eventviews
- libsForQt512.incidenceeditor
- libsForQt512.kaddressbook
- libsForQt512.kalarm
- libsForQt512.kalendar
- libsForQt512.kdepim-addons
- libsForQt512.kdepim-runtime
- libsForQt512.kgpg
- libsForQt512.kmail
- libsForQt512.kmail-account-wizard
- libsForQt512.kmailtransport
- libsForQt512.knotes
- libsForQt512.kontact
- libsForQt512.korganizer
- libsForQt512.libgravatar
- libsForQt512.libkdepim
- libsForQt512.libksieve
- libsForQt512.mailcommon
- libsForQt512.mailimporter
- libsForQt512.mbox-importer
- libsForQt512.messagelib
- libsForQt512.pim-data-exporter
- libsForQt512.pim-sieve-editor
- libsForQt512.pimcommon
- libsForQt512.zanshin
- libsForQt514.akonadi
- libsForQt514.akonadi-calendar
- libsForQt514.akonadi-calendar-tools
- libsForQt514.akonadi-contacts
- libsForQt514.akonadi-import-wizard
- libsForQt514.akonadi-mime
- libsForQt514.akonadi-notes
- libsForQt514.akonadi-search
- libsForQt514.akonadiconsole
- libsForQt514.akregator
- libsForQt514.calendarsupport
- libsForQt514.eventviews
- libsForQt514.incidenceeditor
- libsForQt514.kaddressbook
- libsForQt514.kalarm
- libsForQt514.kalendar
- libsForQt514.kdepim-addons
- libsForQt514.kdepim-runtime
- libsForQt514.kgpg
- libsForQt514.kmail
- libsForQt514.kmail-account-wizard
- libsForQt514.kmailtransport
- libsForQt514.knotes
- libsForQt514.kontact
- libsForQt514.korganizer
- libsForQt514.libgravatar
- libsForQt514.libkdepim
- libsForQt514.libksieve
- libsForQt514.mailcommon
- libsForQt514.mailimporter
- libsForQt514.mbox-importer
- libsForQt514.messagelib
- libsForQt514.pim-data-exporter
- libsForQt514.pim-sieve-editor
- libsForQt514.pimcommon
- libsForQt514.zanshin
- unixODBCDrivers.mysql

  1 package failed to build:

- snabb

  57 packages built:

- automysqlbackup
- calligra
- diesel-cli
- digikam
- kmymoney
- libsForQt5.akonadi (libsForQt515.akonadi ,plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-mime (libsForQt515.akonadi-mime ,plasma5Packages.akonadi-mime)
- libsForQt5.akonadi-notes (libsForQt515.akonadi-notes ,plasma5Packages.akonadi-notes)
- libsForQt5.akonadi-search (libsForQt515.akonadi-search ,plasma5Packages.akonadi-search)
- libsForQt5.akonadiconsole (libsForQt515.akonadiconsole ,plasma5Packages.akonadiconsole)
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.eventviews (libsForQt515.eventviews ,plasma5Packages.eventviews)
- libsForQt5.incidenceeditor (libsForQt515.incidenceeditor ,plasma5Packages.incidenceeditor)
- libsForQt5.kaddressbook (libsForQt515.kaddressbook ,plasma5Packages.kaddressbook)
- libsForQt5.kalarm (libsForQt515.kalarm ,plasma5Packages.kalarm)
- libsForQt5.kalendar (libsForQt515.kalendar ,plasma5Packages.kalendar)
- libsForQt5.kdepim-addons (libsForQt515.kdepim-addons ,plasma5Packages.kdepim-addons)
- libsForQt5.kdepim-runtime (libsForQt515.kdepim-runtime ,plasma5Packages.kdepim-runtime)
- libsForQt5.kgpg (libsForQt515.kgpg ,plasma5Packages.kgpg)
- libsForQt5.kmail (libsForQt515.kmail ,plasma5Packages.kmail)
- libsForQt5.kmail-account-wizard (libsForQt515.kmail-account-wizard ,plasma5Packages.kmail-account-wizard)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.knotes (libsForQt515.knotes ,plasma5Packages.knotes)
- libsForQt5.kontact (libsForQt515.kontact ,plasma5Packages.kontact)
- libsForQt5.korganizer (libsForQt515.korganizer ,plasma5Packages.korganizer)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.libksieve (libsForQt515.libksieve ,plasma5Packages.libksieve)
- libsForQt5.mailcommon (libsForQt515.mailcommon ,plasma5Packages.mailcommon)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.mbox-importer (libsForQt515.mbox-importer ,plasma5Packages.mbox-importer)
- libsForQt5.messagelib (libsForQt515.messagelib ,plasma5Packages.messagelib)
- libsForQt5.pim-data-exporter (libsForQt515.pim-data-exporter ,plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (libsForQt515.pim-sieve-editor ,plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- libsForQt5.zanshin (libsForQt515.zanshin ,plasma5Packages.zanshin)
- lua51Packages.luadbi-mysql
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- lua53Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- mariadb (mariadb_106)
- mariadb_104
- mariadb_105
- mariadb_107
- mariadb_108
- perl532Packages.MySQLDiff
- perl534Packages.MySQLDiff
- shmig
- sogo
- sope
- trojita
- zoneminder
