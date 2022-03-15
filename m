From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Tue, 15 Mar 2022 11:13:24 +0000
Message-ID: <163431.c1067860602@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#issuecomment-1067860602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally I'm getting
```
hash mismatch in fixed-output derivation '/nix/store/7wvrgia71mrr658rpxak3dw6aszqid0b-plantuml-server-1.2022.2-deps':
  wanted: sha256:1042nkxic732ppjma2lc894c8812h4js8dijm73k05v3gq2q45q2
  got:    sha256:1vc2j6xk1csagbsx15qdgxsglhmm75rsj8npjf19qj0i8k8jd46y
cannot build derivation '/nix/store/mllvsyizjl5frnwpsic5gp1msivxz0n5-plantuml-server-1.2022.2.drv': 1 dependencies couldn't be built
```
