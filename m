From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.03.12 -> 2.03.14
Date: Thu, 21 Oct 2021 14:57:53 +0000
Message-ID: <142369.c948702686@nixpkgs.nixlore.dev>
In-Reply-To: <142369@nixpkgs.nixlore.dev>
References: <142369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142369#issuecomment-948702686
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The also started using `systemd-run` in `69-dm-lvm.rules.in`, not only in `69-dm-lvm-metad.rules.in`. I'll push a fix soon.
