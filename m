From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: build using hspec-tasty 1.1.6, hspec-golden 0.1.0.3
Date: Thu, 07 Apr 2022 06:57:07 +0000
Message-ID: <167642.c1091147722@nixpkgs.nixlore.dev>
In-Reply-To: <167642@nixpkgs.nixlore.dev>
References: <167642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167642#issuecomment-1091147722
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p nixpkgs-review --run 'nixpkgs-review rev HEAD'
7 packages built:
elmPackages.create-elm-app elmPackages.elm elmPackages.elm-coverage elmPackages.elm-format elmPackages.elm-instrument elmPackages.elm-verify-examples elmPackages.elmi-to-json
```
