From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wtforms: 2.3.3 -> 3.0.1
Date: Sun, 16 Jan 2022 23:16:13 +0000
Message-ID: <155221.c1013973738@nixpkgs.nixlore.dev>
In-Reply-To: <155221@nixpkgs.nixlore.dev>
References: <155221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155221#issuecomment-1013973738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 155221` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- etesync-dav: log was empty

  12 packages failed to build and are new build failures:

- apache-airflow: log was empty
- (python39Packages.apache-airflow): log was empty
- buku: log was empty
- python310Packages.apache-airflow: log was empty
- python310Packages.flask-admin: log was empty
- python310Packages.flask-appbuilder: log was empty
- python310Packages.ihatemoney: log was empty
- python310Packages.wtf-peewee: log was empty
- python39Packages.flask-admin: log was empty
- python39Packages.flask-appbuilder: log was empty
- python39Packages.ihatemoney: log was empty
- python39Packages.wtf-peewee: log was empty

8 packages built:

- archivy
- calibre-web
- python310Packages.flask-mongoengine
- python310Packages.flask_wtf
- python310Packages.wtforms
- python39Packages.flask-mongoengine
- python39Packages.flask_wtf
- python39Packages.wtforms
