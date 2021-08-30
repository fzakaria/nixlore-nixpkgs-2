From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 09:55:31 +0000
Message-ID: <136101.c908207418@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-908207418
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that one might be the issue with my build machine (might)
+ Another error i got here:
```
error: hash mismatch in fixed-output derivation '/nix/store/03xiy4f1115anvcinx6xfqqj0k3sc82x-oni2-fetch-deps.drv':
         specified: sha256-k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=
            got:    sha256-qxQ7Dznxqv6yqMaXyWqkCN8cwlU/BY8jL3HHF486OEw=
error: 1 dependencies of derivation '/nix/store/iijrvcb1lfj9kxixdchs18r33ap2vsn6-oni2-0.5.7.drv' failed to build
