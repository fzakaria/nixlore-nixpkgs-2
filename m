From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Sat, 08 Oct 2022 21:44:50 +0000
Message-ID: <195082.rc990698766@nixpkgs.nixlore.dev>
In-Reply-To: <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r990698766
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -408,6 +408,7 @@
>    ./services/desktops/neard.nix
>    ./services/desktops/profile-sync-daemon.nix
>    ./services/desktops/system-config-printer.nix
> +  ./services/desktops/system76-scheduler.nix

Put the module in a separate commit.
