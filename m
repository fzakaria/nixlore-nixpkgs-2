From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.trakt: init at 1.0, coqPackages.smtcoq: init at itp22
Date: Sun, 17 Apr 2022 13:48:30 +0000
Message-ID: <162265.c1100879839@nixpkgs.nixlore.dev>
In-Reply-To: <162265@nixpkgs.nixlore.dev>
References: <162265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162265#issuecomment-1100879839
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really surprised that ofborg didn't fail CI here even though cln failed to build: https://logs.nix.ci/?key=nixos/nixpkgs.162265&attempt_id=b7315ae6-ac87-448d-a6b4-4bfc712ab818
```
error: build of '/nix/store/dqninbrx9wp5rln6amikn5w76xxr1lkl-coq8.13-smtcoq-itp22.drv', '/nix/store/s12fa4gvhv4nkll56nmhjm2dbm5v03y8-cln-1.3.6.drv' failed
```
