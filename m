From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 2.9.2 -> 2.10.0
Date: Tue, 05 Jan 2021 01:54:36 +0000
Message-ID: <108145.c754334262@nixpkgs.nixlore.dev>
In-Reply-To: <108145@nixpkgs.nixlore.dev>
References: <108145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108145#issuecomment-754334262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108145` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.sqlalchemy_migrate

  1 package failed to build and are new build failure:

- pytrainer: log was empty

29 packages built:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- buildbot-worker (python38Packages.buildbot-worker)
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-pkg
- python37Packages.buildbot-plugins.console-view
- python37Packages.buildbot-plugins.grid-view
- python37Packages.buildbot-plugins.waterfall-view
- python37Packages.buildbot-plugins.wsgi-dashboards
- python37Packages.buildbot-plugins.www
- python37Packages.buildbot-ui
- python37Packages.buildbot-worker
- python37Packages.sqlalchemy_migrate
- python38Packages.buildbot-pkg
- python38Packages.buildbot-plugins.console-view
- python38Packages.buildbot-plugins.grid-view
- python38Packages.buildbot-plugins.waterfall-view
- python38Packages.buildbot-plugins.wsgi-dashboards
- python38Packages.buildbot-plugins.www
- python38Packages.sqlalchemy_migrate
- python39Packages.buildbot-pkg
- python39Packages.buildbot-plugins.console-view
- python39Packages.buildbot-plugins.grid-view
- python39Packages.buildbot-plugins.waterfall-view
- python39Packages.buildbot-plugins.wsgi-dashboards
- python39Packages.buildbot-plugins.www
- python39Packages.buildbot-worker
