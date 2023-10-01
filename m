From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Sun, 01 Oct 2023 17:53:17 +0000
Message-ID: <257458.c1742152530@nixpkgs.nixlore.dev>
In-Reply-To: <257458@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#issuecomment-1742152530
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(and using `pkgs.config.allowUnfree` does fix it)
