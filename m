From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.65.0 -> 1.65.1
Date: Thu, 10 Mar 2022 04:28:50 +0000
Message-ID: <163397.r905304935@nixpkgs.nixlore.dev>
In-Reply-To: <163397@nixpkgs.nixlore.dev>
References: <163397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163397#pullrequestreview-905304935
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested vscode-fhs on x86_64-linux (xorg), [changes](https://github.com/microsoft/vscode/compare/1.65.0...1.65.1) LGTM.
Going to land this in a few hours unless objections raised (or someone merge this faster than me).

---

Result of `nixpkgs-review pr 163397` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- vscode
- vscode-fhs
- vscode-with-extensions
