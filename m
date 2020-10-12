From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cocotb: fix tests, 1.3.1 -> 1.3.2
Date: Mon, 12 Oct 2020 13:20:24 +0000
Message-ID: <100272.r506612859@nixpkgs.nixlore.dev>
In-Reply-To: <100272@nixpkgs.nixlore.dev>
References: <100272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100272#pullrequestreview-506612859
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM. Nitpicks: could move comments out of checkPhase, and this actually applies to both python27 & python3 (commit/title says py3)
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on linux 86_64: 

```
https://github.com/NixOS/nixpkgs/pull/100272
3 packages built:
python27Packages.cocotb python37Packages.cocotb python38Packages.cocotb
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
