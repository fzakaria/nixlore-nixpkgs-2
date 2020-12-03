From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.ftp: enable FTPS support
Date: Thu, 03 Dec 2020 18:10:26 +0000
Message-ID: <105808.c738186971@nixpkgs.nixlore.dev>
In-Reply-To: <105808@nixpkgs.nixlore.dev>
References: <105808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105808#issuecomment-738186971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105808` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- hhvm
- php73Packages.phpmd

  13 packages failed to build:

- drush
- php73
- php73Extensions.ftp
- php73Packages.box
- php73Packages.composer
- php73Packages.composer2
- php73Packages.php-cs-fixer
- php73Packages.php-parallel-lint
- php73Packages.phpcbf
- php73Packages.phpcs
- php73Packages.phpstan
- php73Packages.psalm
- php73Packages.psysh

  43 packages built:

- adminer
- arcanist
- icingaweb2
- libsForQt5.kcachegrind (kdeApplications.kcachegrind ,libsForQt515.kcachegrind)
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php (php74)
- phpExtensions.ftp (php74Extensions.ftp)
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
- phpPackages.psysh (php74Packages.psysh)
- php80
- php80Extensions.ftp
- php80Packages.box
- php80Packages.composer
- php80Packages.composer2
- php80Packages.php-cs-fixer
- php80Packages.php-parallel-lint
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpmd
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- pulseeffects
- qcachegrind
- unit
- wp-cli
- yle-dl
```
  configure: error: Cannot find OpenSSL's <evp.h> 
```
