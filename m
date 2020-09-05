From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd: 0.10.0 -> 2020-09-02
Date: Sat, 05 Sep 2020 10:04:02 +0000
Message-ID: <97018.r483045522@nixpkgs.nixlore.dev>
In-Reply-To: <97018@nixpkgs.nixlore.dev>
References: <97018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97018#pullrequestreview-483045522
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`openocd` builds & runs, macos 10.14. Reverse dependency `tinygo` doesn't, but it seems to be already broken on darwin.

Both build & run, non-nixos linux x86_64.

Reviewed-by: risicle <risicle@users.noreply.github.com>
