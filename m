From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Sun, 16 Aug 2020 09:41:33 +0000
Message-ID: <93654.c674504922@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-674504922
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a `nix-review`, and got an error:

```
hash mismatch in fixed-output derivation '/nix/store/arpdb9sxb95xl79bh9yljmmw3alaas0g-jellyfin_10.6.2.tar.gz':
  wanted: sha256:0dw9fvxwpbm4pn5m8lqvn7nzysn8ks9n92frs3pidifvxlnzawzz
  got:    sha256:16yib2k9adch784p6p0whgfb6lrjzwiigg1n14cp88dx64hyhxhb
```
