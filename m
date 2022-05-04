From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.home-assistant.openFirewall = true` causes "obsolete option" warning for `port`
Date: Wed, 04 May 2022 01:47:54 +0000
Message-ID: <171198.c1116858517@nixpkgs.nixlore.dev>
In-Reply-To: <171198@nixpkgs.nixlore.dev>
References: <171198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171198#issuecomment-1116858517
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. I copied the names out of the `maintainers/team-list.nix` file as there's no GitHub team for it, but I forgot to indirect through `maintainers/maintainer-list.nix`. Is there any simple way to look up the github handles for a given module? I'm not even sure how to get at the module `meta` programmatically.
