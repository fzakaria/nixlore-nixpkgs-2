From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cattrs: 1.7.0 -> 1.8.0
Date: Fri, 20 Aug 2021 23:42:50 +0000
Message-ID: <135006.c903009982@nixpkgs.nixlore.dev>
In-Reply-To: <135006@nixpkgs.nixlore.dev>
References: <135006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135006#issuecomment-903009982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135006` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python38Packages.tvdb_api
- python39Packages.tvdb_api
- tvnamer

  3 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.apache-airflow: log was empty
- python39Packages.apache-airflow: log was empty

11 packages built:

- cryptop
- home-assistant
- mnamer
- python38Packages.bsblan
- python38Packages.cattrs
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.bsblan
- python39Packages.cattrs
- python39Packages.pysychonaut
- python39Packages.requests-cache
