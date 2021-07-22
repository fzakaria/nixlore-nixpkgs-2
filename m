From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nengo-gui: init at 0.4.8
Date: Thu, 22 Jul 2021 15:15:48 +0000
Message-ID: <130015.rc674906353@nixpkgs.nixlore.dev>
In-Reply-To: <130015.rc674834334@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev> <130015.rc674834334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015#discussion_r674906353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29923,6 +29923,8 @@ in
>  
>    ### SCIENCE/MACHINE LEARNING
>  
> +  nengo-gui = python3Packages.callPackage ../applications/science/machine-learning/nengo-gui { };

Why can't I apply this?
