From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: support darwin platform
Date: Sun, 15 Nov 2020 00:48:51 +0000
Message-ID: <103748.r530758277@nixpkgs.nixlore.dev>
In-Reply-To: <103748@nixpkgs.nixlore.dev>
References: <103748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103748#pullrequestreview-530758277
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review on x86_64-darwin:
```
4 package built:
chicken egg2nix ugarit ugarit-manifest-maker
```

Also
```
# nix build -f nixpkgs chickenPackages_4 chickenPackages_5
[10 built]
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
