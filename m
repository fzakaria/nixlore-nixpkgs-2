From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 03 Jan 2023 04:31:48 +0000
Message-ID: <208780.rc1060272649@nixpkgs.nixlore.dev>
In-Reply-To: <208780.rc1060211117@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev> <208780.rc1060211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#discussion_r1060272649
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -94,6 +94,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>    And backup your data.
>  
> +- `services.dhcpcd` is now started with additional systemd sandbox/hardening options for better security.

No, a simple notification. Deleted.
