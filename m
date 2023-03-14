From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Tue, 14 Mar 2023 19:39:45 +0000
Message-ID: <206983.rc1136097893@nixpkgs.nixlore.dev>
In-Reply-To: <206983.patch.70e95c699a21@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev> <206983.patch.70e95c699a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#discussion_r1136097893
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -172,6 +172,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>    - `services.openssh.ciphers` to `services.openssh.settings.Ciphers`
>    - `services.openssh.gatewayPorts` to `services.openssh.settings.GatewayPorts`
>  
> +- `netbox` was upgraded from the 3.3 branch to the 3.4 branch. Please make sure to check the breaking changes mentioned in the [3.4.0 release notes](https://github.com/netbox-community/netbox/releases/tag/v3.4.0)

this should be removed?
