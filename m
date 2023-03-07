From: "raymens" <raymens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-clion/rider-eap: init at 2023.1-EAP7
Date: Tue, 07 Mar 2023 11:22:30 +0000
Message-ID: <219902.c1457998122@nixpkgs.nixlore.dev>
In-Reply-To: <219902@nixpkgs.nixlore.dev>
References: <219902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219902#issuecomment-1457998122
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is often difficult to keep the release channel updated, eap channel with its frequent update might be even more challenging, is it better for the user to create an overlay and override the `version.json`? My worry is that if one chooses to be using EAP they would want to stay on the bleeding edge, and it is likely better for them to maintain an overlay and keep the version updated. Since JetBrains IDEs are non-free, there's no build cache to utilise anyway.
> 
> I do imagine the original intention of abstracting out `version.json` is to make it possible to change all the channels entirely.

Thanks for your input, keeping it up to date is a valid concern I share. I will await other input before continuing.
