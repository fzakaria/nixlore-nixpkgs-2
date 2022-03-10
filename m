From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.65.0 -> 1.65.1
Date: Thu, 10 Mar 2022 04:28:41 +0000
Message-ID: <163438.r905304851@nixpkgs.nixlore.dev>
In-Reply-To: <163438@nixpkgs.nixlore.dev>
References: <163438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163438#pullrequestreview-905304851
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No regressions on nixos tests, tested vscodium on x86_64-linux (xorg), [changes](https://github.com/microsoft/vscode/compare/1.65.0...1.65.1) LGTM.
Going to land this in a few hours unless objections raised (or someone merge this faster than me).

---

Result of `nixpkgs-review pr 163438` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- vscodium
- vscodium-fhs

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
