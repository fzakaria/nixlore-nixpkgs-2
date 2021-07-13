From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.push-receiver: init at 0.1.1
Date: Tue, 13 Jul 2021 21:31:30 +0000
Message-ID: <130078.rc669124867@nixpkgs.nixlore.dev>
In-Reply-To: <130078.rc669033812@nixpkgs.nixlore.dev>
References: <130078@nixpkgs.nixlore.dev> <130078.rc669033812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130078#discussion_r669124867
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5645,6 +5645,8 @@ in {
>  
>    purl = callPackage ../development/python-modules/purl { };
>  
> +  push_receiver = callPackage ../development/python-modules/push_receiver { };

Thanks, done!
