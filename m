From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Mon, 21 Jun 2021 19:47:18 +0000
Message-ID: <127479.rc655659128@nixpkgs.nixlore.dev>
In-Reply-To: <127479.rc654981688@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.rc654981688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r655659128
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -48,6 +48,7 @@ in
>    boot-stage1 = handleTest ./boot-stage1.nix {};
>    borgbackup = handleTest ./borgbackup.nix {};
>    botamusique = handleTest ./botamusique.nix {};
> +  btrbk = handleTest ./btrbk.nix {};

done
