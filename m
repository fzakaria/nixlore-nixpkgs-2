From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] tailscale: 1.4.4 -> 1.8.3
Date: Sat, 01 May 2021 14:57:21 +0000
Message-ID: <121400.c830645452@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400#issuecomment-830645452
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` is happy:

```
nox-review pr 121400
=== Reviewing PR 121400 : [20.09] tailscale: 1.4.4 -> 1.6.0
==> Creating nixpkgs repo in /home/julian/.nox/nixpkgs
==> We're in a git repo, trying to fetch it
==> Fetching base (release-20.09)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Building in /run/user/1000/nox-review-9pg57bxl: tailscale
Invoking nix-build -A tailscale /home/julian/.nox/nixpkgs
/nix/store/2crmw2rkjwdnwckbk0dvb49l46jdpjkh-tailscale-1.6.0
Result in /run/user/1000/nox-review-9pg57bxl
total 0
lrwxrwxrwx 1 julian users 59 May  1 16:56 result -> /nix/store/2crmw2rkjwdnwckbk0dvb49l46jdpjkh-tailscale-1.6.0
```
