From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thunar: init
Date: Sun, 26 Jun 2022 14:19:36 +0000
Message-ID: <179108.c1166547383@nixpkgs.nixlore.dev>
In-Reply-To: <179108@nixpkgs.nixlore.dev>
References: <179108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179108#issuecomment-1166547383
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it appropriate to have both `services.xserver.desktopManager.xfce.thunarPlugins` and `programs.thunar.plugins`?
> 
> After I posted that review I also realized that, and suggested him to use `mkRenamedOption` in this case.

Done.
