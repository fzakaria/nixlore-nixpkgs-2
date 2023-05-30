From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager does not work
Date: Tue, 30 May 2023 20:29:43 +0000
Message-ID: <196280.c1569051936@nixpkgs.nixlore.dev>
In-Reply-To: <196280@nixpkgs.nixlore.dev>
References: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280#issuecomment-1569051936
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installation instructions here https://search.nixos.org/packages?channel=22.11&show=partition-manager&from=0&size=50&sort=relevance&type=packages&query=partition still say

> **How to install partition-manager?**
> Add the following Nix code to your NixOS Configuration, usually located in /etc/nixos/configuration.nix
> ```
>   environment.systemPackages = [
>     pkgs.partition-manager
>   ];
> ```
