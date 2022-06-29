From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Wed, 29 Jun 2022 19:16:29 +0000
Message-ID: <179522.rc910316660@nixpkgs.nixlore.dev>
In-Reply-To: <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r910316660
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -49,6 +65,6 @@ buildGo118Module rec {
>      description = "Container runtimes on MacOS with minimal setup";
>      homepage = "https://github.com/abiosoft/colima";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ aaschmid ];
> +    maintainers = with maintainers; [ aaschmid tricktron ];

Thanks :-)
