From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 14 Jul 2022 17:05:00 +0000
Message-ID: <175379.rc921378273@nixpkgs.nixlore.dev>
In-Reply-To: <175379.patch.d4c74ccf4c45@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.patch.d4c74ccf4c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r921378273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = {
> +    mainProgram = "framesh";
> +    description = "A native web3 interface that lets you interact with dapps";
> +    homepage = "https://frame.sh/";
> +    downloadPage = "https://github.com/floating/frame/releases";
> +    longDescription = "A native web3 interface that lets you sign data, securely manage accounts and transparently interact with dapps via web3 protocols like Ethereum and IPFS";

```suggestion
```
