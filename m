From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: 0.11.4 -> 0.11.5
Date: Fri, 11 Aug 2023 07:10:12 +0000
Message-ID: <248227.c1674300604@nixpkgs.nixlore.dev>
In-Reply-To: <248227@nixpkgs.nixlore.dev>
References: <248227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248227#issuecomment-1674300604
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248227` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- calligra
- trojita

  104 packages failed to build:

- blightmud-tts
- calibre
- chromium
- chromium.sandbox
- ciscoPacketTracer8
- dasher
- digikam
- fast-cli
- godot_4
- godot_4.man
- goldendict-ng
- google-chrome
- google-chrome-beta
- google-chrome-dev
- kile
- kmymoney
- libsForQt5.akonadi-calendar (plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-calendar-tools.dev (plasma5Packages.akonadi-calendar-tools.dev)
- libsForQt5.akonadi-calendar.dev (plasma5Packages.akonadi-calendar.dev)
- libsForQt5.akonadi-contacts (plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-contacts.dev (plasma5Packages.akonadi-contacts.dev)
- libsForQt5.akonadi-import-wizard (plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-import-wizard.dev (plasma5Packages.akonadi-import-wizard.dev)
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
- libsForQt5.kcalutils (plasma5Packages.kcalutils)
- libsForQt5.kcalutils.dev (plasma5Packages.kcalutils.dev)
- libsForQt5.kdepim-addons (plasma5Packages.kdepim-addons)
- libsForQt5.kdepim-runtime (plasma5Packages.kdepim-runtime)
- libsForQt5.kgpg (plasma5Packages.kgpg)
- libsForQt5.kidentitymanagement (plasma5Packages.kidentitymanagement)
- libsForQt5.kidentitymanagement.dev (plasma5Packages.kidentitymanagement.dev)
- libsForQt5.kleopatra (plasma5Packages.kleopatra)
- libsForQt5.kmail (plasma5Packages.kmail)
- libsForQt5.kmail-account-wizard (plasma5Packages.kmail-account-wizard)
- libsForQt5.kmail.doc (plasma5Packages.kmail.doc)
- libsForQt5.knotes (plasma5Packages.knotes)
- libsForQt5.kontact (plasma5Packages.kontact)
- libsForQt5.korganizer (plasma5Packages.korganizer)
- libsForQt5.kpimtextedit (plasma5Packages.kpimtextedit)
- libsForQt5.kpimtextedit.dev (plasma5Packages.kpimtextedit.dev)
- libsForQt5.ktnef (plasma5Packages.ktnef)
- libsForQt5.ktnef.dev (plasma5Packages.ktnef.dev)
- libsForQt5.libgravatar (plasma5Packages.libgravatar)
- libsForQt5.libgravatar.dev (plasma5Packages.libgravatar.dev)
- libsForQt5.libkdepim (plasma5Packages.libkdepim)
- libsForQt5.libkleo (plasma5Packages.libkleo)
- libsForQt5.libkleo.dev (plasma5Packages.libkleo.dev)
- libsForQt5.libksieve (plasma5Packages.libksieve)
- libsForQt5.libksieve.dev (plasma5Packages.libksieve.dev)
- libsForQt5.mailcommon (plasma5Packages.mailcommon)
- libsForQt5.mailcommon.dev (plasma5Packages.mailcommon.dev)
- libsForQt5.mailimporter (plasma5Packages.mailimporter)
- libsForQt5.mauikit-calendar (plasma5Packages.mauikit-calendar)
- libsForQt5.mbox-importer (plasma5Packages.mbox-importer)
- libsForQt5.messagelib (plasma5Packages.messagelib)
- libsForQt5.messagelib.dev (plasma5Packages.messagelib.dev)
- libsForQt5.okular (plasma5Packages.okular)
- libsForQt5.pim-data-exporter (plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (plasma5Packages.pimcommon)
- libsForQt5.pimcommon.dev (plasma5Packages.pimcommon.dev)
- qt5.qtspeech (libsForQt5.qtspeech)
- qt5.qtspeech.dev (libsForQt5.qtspeech.dev)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libsForQt5.zanshin (plasma5Packages.zanshin)
- maui-shell
- mermaid-filter
- netflix
- orca
- pantheon.elementary-session-settings
- playwright-test
- puppeteer-cli
- python310Packages.pyside6
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pyside6
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- qgroundcontrol
- qt6.full (qt6Packages.full)
- qt6.qtspeech (qt6Packages.qtspeech)
- qt6.qtspeech.dev (qt6Packages.qtspeech.dev)
- rhvoice
- sdrangel
- sharedown
- sitespeed-io
- smb3-foundry
- syncplay
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

  1 package built:

- speechd
