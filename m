From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozillavpn: init at 2.7.1
Date: Tue, 30 Nov 2021 04:50:17 +0000
Message-ID: <147975.rc758928820@nixpkgs.nixlore.dev>
In-Reply-To: <147975@nixpkgs.nixlore.dev>
References: <147975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147975#discussion_r758928820
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -70,6 +70,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [Kea](https://www.isc.org/kea/), ISCs 2nd generation DHCP and DDNS server suite. Available at [services.kea](options.html#opt-services.kea).
>  
> +- [mozillavpn](https://github.com/mozilla-mobile/mozilla-vpn-client), the client for the [Mozilla VPN](https://vpn.mozilla.org/) service. Available as [services.mozillavpn](options.html#opt-services.mozillavpn).
> +

Maybe you want to put this in `nixos/doc/manual/release-notes/rl-2205.section.md`?
