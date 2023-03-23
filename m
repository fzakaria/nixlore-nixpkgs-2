From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix some src hashes found while reviewing #220237
Date: Thu, 23 Mar 2023 18:57:23 +0000
Message-ID: <221014.c1481735809@nixpkgs.nixlore.dev>
In-Reply-To: <221014@nixpkgs.nixlore.dev>
References: <221014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221014#issuecomment-1481735809
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221014` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- datalad
- datalad.dist
- dvc
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist

  18 packages built:

- commitizen
- commitizen.dist
- coursier
- git-annex-remote-dbx
- git-annex-remote-dbx.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- home-assistant-component-tests.debugpy
- pre-commit
- pre-commit.dist
- python310Packages.annexremote
- python310Packages.annexremote.dist
- python310Packages.debugpy
- python310Packages.debugpy.dist
- python311Packages.annexremote
- python311Packages.annexremote.dist
- scala-runners
- vscode-extensions.ms-python.python
