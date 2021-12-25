From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeroconf: 0.37.0 -> 0.38.1
Date: Sat, 25 Dec 2021 21:04:52 +0000
Message-ID: <152045.r840038069@nixpkgs.nixlore.dev>
In-Reply-To: <152045@nixpkgs.nixlore.dev>
References: <152045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152045#pullrequestreview-840038069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in platformio

```
       > ERROR: Could not find a version that satisfies the requirement zeroconf==0.37.* (from platformio) (from versions: none)
       > ERROR: No matching distribution found for zeroconf==0.37.*
       For full logs, run 'nix log /nix/store/j1j07rdzya2x5axl8z13p8zpls1g6v00-platformio-5.2.4.drv'.
```
