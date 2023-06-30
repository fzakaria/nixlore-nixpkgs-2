From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: add pythonImportsCheck
Date: Fri, 30 Jun 2023 09:05:30 +0000
Message-ID: <240595.c1614362926@nixpkgs.nixlore.dev>
In-Reply-To: <240595@nixpkgs.nixlore.dev>
References: <240595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240595#issuecomment-1614362926
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 240595` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.dvclive
- python311Packages.dvclive.dist

  6 packages built:

- dvc
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist
- python310Packages.dvclive
- python310Packages.dvclive.dist
