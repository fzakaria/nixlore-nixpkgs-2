From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix can't build the same pinned flake after update
Date: Thu, 27 May 2021 00:34:12 +0000
Message-ID: <124558.c849212308@nixpkgs.nixlore.dev>
In-Reply-To: <124558@nixpkgs.nixlore.dev>
References: <124558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124558#issuecomment-849212308
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, given that the actual error was `/bin/sh` not found, maybe it's related to #124215 and #124237?
