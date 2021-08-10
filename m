From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: fix musl patches
Date: Tue, 10 Aug 2021 15:17:26 +0000
Message-ID: <133338.r726572868@nixpkgs.nixlore.dev>
In-Reply-To: <133338@nixpkgs.nixlore.dev>
References: <133338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133338#pullrequestreview-726572868
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't run the `installer.lvm` test right now, because `cargo-c` is broken on `staging`, but the `lvm2` package still builds, which is good enough for me.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
