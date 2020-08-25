From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Tests broken in master and staging
Date: Tue, 25 Aug 2020 11:59:57 +0000
Message-ID: <96197.c679980924@nixpkgs.nixlore.dev>
In-Reply-To: <96197@nixpkgs.nixlore.dev>
References: <96197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96197#issuecomment-679980924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error shown in the `log` file (different hashes perhaps):
```
/nix/store/fpb6drmpkmbkk363c24nv5gh9jjn2my2-extra-utils/bin/dmsetup: symbol lookup error: /nix/store/fpb6drmpkmbkk363c24nv5gh9jjn2my2-extra-utils/bin/dmsetup: undefined symbol: dm_udev_create_cookie, version Base
```
