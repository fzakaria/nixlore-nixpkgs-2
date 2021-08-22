From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.immutables: 0.15 -> 0.16
Date: Sun, 22 Aug 2021 21:59:48 +0000
Message-ID: <135259.c903336228@nixpkgs.nixlore.dev>
In-Reply-To: <135259@nixpkgs.nixlore.dev>
References: <135259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135259#issuecomment-903336228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135259` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python38Packages.tvdb_api
- python39Packages.tvdb_api
- tvnamer

  4 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- home-assistant: log was empty
- python38Packages.apache-airflow: log was empty
- python39Packages.apache-airflow: log was empty

12 packages built:

- cryptop
- mnamer
- python38Packages.bsblan
- python38Packages.cattrs
- python38Packages.immutables
- python38Packages.pysychonaut
- python38Packages.requests-cache
- python39Packages.bsblan
- python39Packages.cattrs
- python39Packages.immutables
- python39Packages.pysychonaut
- python39Packages.requests-cache
