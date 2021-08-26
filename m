From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flask-jwt-extended: 4.2.1 -> 4.2.3
Date: Thu, 26 Aug 2021 16:49:04 +0000
Message-ID: <134634.c906575670@nixpkgs.nixlore.dev>
In-Reply-To: <134634@nixpkgs.nixlore.dev>
References: <134634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134634#issuecomment-906575670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 134634` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.apache-airflow: log was empty
- python39Packages.apache-airflow: log was empty

4 packages built:

- python38Packages.flask-appbuilder
- python38Packages.flask-jwt-extended
- python39Packages.flask-appbuilder
- python39Packages.flask-jwt-extended
