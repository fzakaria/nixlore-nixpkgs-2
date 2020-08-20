From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undmg: 1.0.5 -> 1.1.0
Date: Thu, 20 Aug 2020 01:12:38 +0000
Message-ID: <95825.r471062860@nixpkgs.nixlore.dev>
In-Reply-To: <95825@nixpkgs.nixlore.dev>
References: <95825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95825#pullrequestreview-471062860
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via nix-review:

```
https://github.com/NixOS/nixpkgs/pull/95825
4 packages failed to build:
linuxPackages_4_14.prl-tools linuxPackages_4_4.prl-tools linuxPackages_4_9.prl-tools zandronum

2 packages built:
fmodex undmg
```

All failed packages also fail on master.

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
