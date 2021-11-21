From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sabnzbd: add package option
Date: Sun, 21 Nov 2021 16:28:40 +0000
Message-ID: <146728.c974849478@nixpkgs.nixlore.dev>
In-Reply-To: <146728@nixpkgs.nixlore.dev>
References: <146728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146728#issuecomment-974849478
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you're looking for overlays. This is exactly what overlays are for.

There are many other services with this same option: https://search.nixos.org/options?channel=21.05&from=0&size=50&sort=relevance&type=packages&query=package

Is there a style guide for when overlays should be used vs adding a package option to the module?
