From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apispec: 4.6.0 -> 4.7.0
Date: Tue, 06 Jul 2021 00:35:35 +0000
Message-ID: <128949.c874382380@nixpkgs.nixlore.dev>
In-Reply-To: <128949@nixpkgs.nixlore.dev>
References: <128949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128949#issuecomment-874382380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 128949` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.flask-appbuilder: log was empty
- python39Packages.flask-appbuilder: log was empty

2 packages built:

- python38Packages.apispec
- python39Packages.apispec
