From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix some src hashes found while reviewing #220237
Date: Mon, 13 Mar 2023 21:34:05 +0000
Message-ID: <221014.c1466994862@nixpkgs.nixlore.dev>
In-Reply-To: <221014@nixpkgs.nixlore.dev>
References: <221014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221014#issuecomment-1466994862
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221014` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dvc
- dvc-with-remotes
- python311Packages.debugpy

  12 packages built:

- commitizen
- coursier
- datalad
- git-annex-remote-dbx
- git-annex-remote-googledrive
- home-assistant-component-tests.debugpy
- pre-commit
- python310Packages.annexremote
- python310Packages.debugpy
- python311Packages.annexremote
- scala-runners
- vscode-extensions.ms-python.python
