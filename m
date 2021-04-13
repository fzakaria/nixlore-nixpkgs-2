From: "Riey" <Riey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Tue, 13 Apr 2021 05:12:42 +0000
Message-ID: <119058.c818442005@nixpkgs.nixlore.dev>
In-Reply-To: <119058@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#issuecomment-818442005
X-GitHub-Login: Riey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I check manual with this script from CI `NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux`

## Rendered

![20210413141003](https://user-images.githubusercontent.com/14910534/114500019-3e3f5c80-9c62-11eb-94f6-5549dfbcfa75.png)
