From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager does not work
Date: Thu, 03 Nov 2022 11:56:33 +0000
Message-ID: <196280.c1301992238@nixpkgs.nixlore.dev>
In-Reply-To: <196280@nixpkgs.nixlore.dev>
References: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280#issuecomment-1301992238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the question now is can it be made to work when dumped into systemPackages?

It easily because it requires a running service.

> Like how would you discover that you have to install it with programs.partition-manager.enable?

Right now you need to know that but that's a general issue being tracked in nixos-search repo.
