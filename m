From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replaced duplicate homepage link with packages link
Date: Thu, 09 Feb 2023 18:58:00 +0000
Message-ID: <215550.rc1101900894@nixpkgs.nixlore.dev>
In-Reply-To: <215550.patch.dd09a130fb55@nixpkgs.nixlore.dev>
References: <215550@nixpkgs.nixlore.dev> <215550.patch.dd09a130fb55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215550#discussion_r1101900894
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -14,7 +14,7 @@
>  
>  [Nixpkgs](https://github.com/nixos/nixpkgs) is a collection of over
>  80,000 software packages that can be installed with the
> -[Nix](https://nixos.org/nix/) package manager. It also implements
> +[Nix](https://search.nixos.org/packages) package manager. It also implements

```suggestion
[Nix](https://github.com/nixos/nix) package manager. It also implements
```

I couldn't find a dedicated page for nix on nixos.org, I think the github repository might be better here than the search page
