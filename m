From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sun, 20 Mar 2022 10:46:58 +0000
Message-ID: <164016.c1073222664@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#issuecomment-1073222664
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we squash the `systemd-user` bits into a single commit or split it off into a new PR?  Given it adds new functionaltiy it's a bit hard to follow that it's interwoven with plain refactorings.

Apart from that LGTM
