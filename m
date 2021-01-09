From: "manojkarthick" <manojkarthick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expenses: init at 0.2.1
Date: Sat, 09 Jan 2021 05:56:46 +0000
Message-ID: <108753.rc554296773@nixpkgs.nixlore.dev>
In-Reply-To: <108753.rc554295946@nixpkgs.nixlore.dev>
References: <108753@nixpkgs.nixlore.dev> <108753.rc554295946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108753#discussion_r554296773
X-GitHub-Login: manojkarthick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21430,6 +21430,8 @@ in
>  
>    exercism = callPackage ../applications/misc/exercism { };
>  
> +  expenses = callPackage ../applications/misc/expenses {} ;

@SuperSandro2000 Updated
