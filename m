From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tenacity: 7.0.0 -> 8.0.1
Date: Thu, 26 Aug 2021 16:56:17 +0000
Message-ID: <135362.c906580456@nixpkgs.nixlore.dev>
In-Reply-To: <135362@nixpkgs.nixlore.dev>
References: <135362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135362#issuecomment-906580456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135362` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.apache-airflow: log was empty
- python39Packages.apache-airflow: log was empty

15 packages built:

- ansible-lint (python39Packages.ansible-lint)
- git-annex-remote-googledrive
- home-assistant
- python38Packages.aiokef
- python38Packages.ansible-lint
- python38Packages.papermill
- python38Packages.pyathena
- python38Packages.smart-meter-texas
- python38Packages.tenacity
- python39Packages.aiokef
- python39Packages.papermill
- python39Packages.pyathena
- python39Packages.smart-meter-texas
- python39Packages.tenacity
- rapid-photo-downloader
