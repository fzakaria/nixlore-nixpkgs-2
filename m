From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.4 -> 2.7.5
Date: Thu, 03 Jun 2021 17:17:49 +0000
Message-ID: <125538.c854042252@nixpkgs.nixlore.dev>
In-Reply-To: <125538@nixpkgs.nixlore.dev>
References: <125538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125538#issuecomment-854042252
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Keij0 can you test this? 

```
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 125538"
./results/tdesktop/bin/tdesktop
```
