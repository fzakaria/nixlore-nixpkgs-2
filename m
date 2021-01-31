From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 14:27:16 +0000
Message-ID: <111375.r579899819@nixpkgs.nixlore.dev>
In-Reply-To: <111375@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#pullrequestreview-579899819
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just tried to build this but something is going wrong.
```
hash mismatch in fixed-output derivation '/nix/store/qg2803fwr0fvg6k2cdvb58vm4ggkh2f6-03f036cbccdd8699f5fe8540ef317595a35bceb8.patch.drv':
  specified: sha256-grrxQdmoUgpFpzYtSP7c2tLhQn+gmFwl06+VCqlHVyw=                                                 
     got:    sha256-wVe7tlUaTnIMP6ugBeG3LkaS0wTG/14OaFaRvUcZfco=
```
