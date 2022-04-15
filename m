From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowPhaser: init at 1.1.1
Date: Fri, 15 Apr 2022 21:37:37 +0000
Message-ID: <162097.c1100425122@nixpkgs.nixlore.dev>
In-Reply-To: <162097@nixpkgs.nixlore.dev>
References: <162097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162097#issuecomment-1100425122
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how to hold it:
```
[nix-shell:~/.cache/nixpkgs-review/pr-162097]$ ChowPhaserStereo
Segmentation fault (core dumped)

[nix-shell:~/.cache/nixpkgs-review/pr-162097]$ ChowPhaserMono
Segmentation fault (core dumped)
```
