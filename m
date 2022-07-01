From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't use utillinux alias
Date: Fri, 01 Jul 2022 22:04:22 +0000
Message-ID: <179291.c1172745737@nixpkgs.nixlore.dev>
In-Reply-To: <179291@nixpkgs.nixlore.dev>
References: <179291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179291#issuecomment-1172745737
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1442:  utillinux = util-linux; # Added 2020-11-24

A job for `./maintainer/scripts/remove-old-aliases.py`.
