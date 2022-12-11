From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.7.9 -> 2.0.9
Date: Sun, 11 Dec 2022 09:59:56 +0000
Message-ID: <202175.r1212669511@nixpkgs.nixlore.dev>
In-Reply-To: <202175@nixpkgs.nixlore.dev>
References: <202175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202175#pullrequestreview-1212669511
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reasons I cannot find source code for this version, I guess it is now ... non-free?

Also maybe since the project is merged, can we remove [`rambox-pro`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/rambox/pro.nix) at the same time? We can add an entry in `pkgs/top-level/aliases.nix` to alias it to this package. :thinking:
