From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: 6.1.0 -> 6.2.0
Date: Tue, 04 Jan 2022 16:10:30 +0000
Message-ID: <146526.c1004940641@nixpkgs.nixlore.dev>
In-Reply-To: <146526@nixpkgs.nixlore.dev>
References: <146526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146526#issuecomment-1004940641
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we move forward with this by using `pkgs.meson_0_60`?

Resolved the merge conflict, rebased on master, and using `meson_0_60`. All NixOS tests I tried still worked, which is a good sign I think. Rebase available at https://github.com/Synthetica9/nixpkgs/commits/qemu-6.2.0
