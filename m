From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] perlPackages.DBI: 1.642 -> 1.643 (for CVE-2020-14392, CVE-2020-14393)
Date: Fri, 25 Sep 2020 17:23:02 +0000
Message-ID: <98219.c699053072@nixpkgs.nixlore.dev>
In-Reply-To: <98219@nixpkgs.nixlore.dev>
References: <98219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98219#issuecomment-699053072
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 98219` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  3 packages failed to build:

- kdeApplications.kdepim-addons
- openxpki
- unixODBCDrivers.mysql

  134 packages built:

- akonadi (kdeApplications.akonadi)
- akregator (kdeApplications.akregator)
- almanah
- automysqlbackup
- check-mssql-health
- diesel-cli
- digikam
- gnome3.evolution
- hydra-migration
- hydra-unstable
- kaddressbook (kdeApplications.kaddressbook)
- kdeApplications.akonadi-calendar
- kdeApplications.akonadi-contacts
- kdeApplications.akonadi-import-wizard
- kdeApplications.akonadi-mime
- kdeApplications.akonadi-notes
- kdeApplications.akonadi-search
- kdeApplications.akonadiconsole
- kdeApplications.calendarsupport
- kdeApplications.eventviews
- kdeApplications.incidenceeditor
- kdeApplications.kalarm
- kdeApplications.kalarmcal
- kdeApplications.kdepim-apps-libs
- kdeApplications.kdepim-runtime
- kgpg (kdeApplications.kgpg)
- kmail (kdeApplications.kmail)
- kdeApplications.kmail-account-wizard
- kdeApplications.kmailtransport
- kdeApplications.knotes
- kontact (kdeApplications.kontact)
- korganizer (kdeApplications.korganizer)
- kdeApplications.libgravatar
- kdeApplications.libkdepim
- kdeApplications.libksieve
- kdeApplications.mailcommon
- kdeApplications.mailimporter
- kdeApplications.mbox-importer
- kdeApplications.messagelib
- kdeApplications.pim-data-exporter
- kdeApplications.pim-sieve-editor
- kdeApplications.pimcommon
- kmymoney
- longview
- mysql (mariadb)
- munin
- ninka
- nix-serve
- perl528Packages.AppSqitch
- perl528Packages.Autodia
- perl528Packages.CatalystAuthenticationStoreDBIxClass
- perl528Packages.CatalystModelDBICSchema
- perl528Packages.CatalystViewCSV
- perl528Packages.Connector
- perl528Packages.DBDMock
- perl528Packages.DBDOracle
- perl528Packages.DBDPg
- perl528Packages.DBDSQLite
- perl528Packages.DBDmysql
- perl528Packages.DBDsybase
- perl528Packages.DBI
- perl528Packages.DBICxTestDatabase
- perl528Packages.DBIxClass
- perl528Packages.DBIxClassCandy
- perl528Packages.DBIxClassCursorCached
- perl528Packages.DBIxClassDynamicDefault
- perl528Packages.DBIxClassHTMLWidget
- perl528Packages.DBIxClassHelpers
- perl528Packages.DBIxClassInflateColumnSerializer
- perl528Packages.DBIxClassIntrospectableM2M
- perl528Packages.DBIxClassSchemaLoader
- perl528Packages.DBIxConnector
- perl528Packages.DBIxDBSchema
- perl528Packages.DBIxIntrospector
- perl528Packages.DBIxSearchBuilder
- perl528Packages.DBIxSimple
- perl528Packages.GoferTransporthttp
- perl528Packages.MojoSQLite
- perl528Packages.Mojomysql
- perl528Packages.PerconaToolkit
- perl528Packages.SQLAbstractLimit
- perl528Packages.SQLTranslator
- perl528Packages.TaskCatalystTutorial
- perl528Packages.Workflow
- perl528Packages.maatkit
- perl530Packages.AppSqitch
- perl530Packages.Autodia
- perl530Packages.CatalystAuthenticationStoreDBIxClass
- perl530Packages.CatalystModelDBICSchema
- perl530Packages.CatalystViewCSV
- perl530Packages.Connector
- perl530Packages.DBDMock
- perl530Packages.DBDOracle
- perl530Packages.DBDPg
- perl530Packages.DBDSQLite
- perl530Packages.DBDmysql
- perl530Packages.DBDsybase
- perl530Packages.DBI
- perl530Packages.DBICxTestDatabase
- perl530Packages.DBIxClass
- perl530Packages.DBIxClassCandy
- perl530Packages.DBIxClassCursorCached
- perl530Packages.DBIxClassDynamicDefault
- perl530Packages.DBIxClassHTMLWidget
- perl530Packages.DBIxClassHelpers
- perl530Packages.DBIxClassInflateColumnSerializer
- perl530Packages.DBIxClassIntrospectableM2M
- perl530Packages.DBIxClassSchemaLoader
- perl530Packages.DBIxConnector
- perl530Packages.DBIxDBSchema
- perl530Packages.DBIxIntrospector
- perl530Packages.DBIxSearchBuilder
- perl530Packages.DBIxSimple
- perl530Packages.GoferTransporthttp
- perl530Packages.MojoSQLite
- perl530Packages.Mojomysql
- perl530Packages.PerconaToolkit
- perl530Packages.SQLAbstractLimit
- perl530Packages.SQLTranslator
- perl530Packages.TaskCatalystTutorial
- perl530Packages.Workflow
- perl530Packages.maatkit
- popfile
- public-inbox
- rt
- slimserver
- snabb
- spamassassin
- sqitchPg
- sympa
- trojita
- x2goserver
- zanshin
- zoneminder
