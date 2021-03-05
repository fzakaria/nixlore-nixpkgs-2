From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.utilmacros: 1.19.2 -> 1.19.3
Date: Fri, 05 Mar 2021 17:30:52 +0000
Message-ID: <111404.c791568099@nixpkgs.nixlore.dev>
In-Reply-To: <111404@nixpkgs.nixlore.dev>
References: <111404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111404#issuecomment-791568099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval

🤔 

```
error: --- ThrownError ----------------------------------------------------------------------------------------------------------------------------------------------------------------- nixrubyPackages_2_5 was deprecated in 2021-02: use a newer version of rubyPackages instead
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command eval --json --impure --expr (import /nix/store/mfcbkv3fasbb3z9g7pssip5qybdi1j3z-nixpkgs-review/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix /run/user/1000/tmpzlqibvwy) failed to run, /run/user/1000/tmpzlqibvwy was stored inspection
https://github.com/NixOS/nixpkgs/pull/111404 failed to build
```
