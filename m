From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysubs2: init at 1.6.1
Date: Mon, 03 Jul 2023 07:36:48 +0000
Message-ID: <238877.c1617537798@nixpkgs.nixlore.dev>
In-Reply-To: <238877@nixpkgs.nixlore.dev>
References: <238877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238877#issuecomment-1617537798
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please change the commit message and PR title to `python310Packages` from `pythonPackages`?
`pythonPackages` refers to `python2` in nixpkgs.

```diff
- pythonPackages.pysubs2: init at 1.6.1
+ python310Packages.pysub2: init at 1.6.1
```
