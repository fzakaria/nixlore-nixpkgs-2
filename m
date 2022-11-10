From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-discord: init at unstable-2022-11-04
Date: Thu, 10 Nov 2022 23:21:06 +0000
Message-ID: <200462.rc1019697371@nixpkgs.nixlore.dev>
In-Reply-To: <200462.patch.1a307c381f4f@nixpkgs.nixlore.dev>
References: <200462@nixpkgs.nixlore.dev> <200462.patch.1a307c381f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200462#discussion_r1019697371
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -130,6 +130,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [expressvpn](https://www.expressvpn.com), the CLI client for ExpressVPN. Available as [services.expressvpn](#opt-services.expressvpn.enable).
>  
> +- [mautrix-discord](https://go.mau.fi/mautrix-discord/) Matrix to Discord hybrid puppeting/relaybot bridge

```suggestion
- [mautrix-discord](https://go.mau.fi/mautrix-discord/) Matrix to Discord hybrid puppeting/relaybot bridge.
```
Don't forget to regenerate mdoc after that.
