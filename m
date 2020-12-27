From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uudeview: don't hardeningDisable format
Date: Sun, 27 Dec 2020 23:21:32 +0000
Message-ID: <99403.c751527766@nixpkgs.nixlore.dev>
In-Reply-To: <99403@nixpkgs.nixlore.dev>
References: <99403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99403#issuecomment-751527766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99403` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- uudeview

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
