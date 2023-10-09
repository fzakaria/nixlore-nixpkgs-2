From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: no DocBook for mkPackageOption
Date: Mon, 09 Oct 2023 20:04:00 +0000
Message-ID: <259927.c1753670053@nixpkgs.nixlore.dev>
In-Reply-To: <259927@nixpkgs.nixlore.dev>
References: <259927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259927#issuecomment-1753670053
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the closest we have to a written timeline is [a comment of yours a while ago](https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961764451), which would definitely allow changing the manual. at some point compatibility requirements of external modules/backports crept in and pushed the minimum release to start removing compat features to 24.05 (cf "23.05 will only be alive for a month after 23.11 is out and non-`*MD` options that work for both aren't hard to write"), can't find a link to that right now.
