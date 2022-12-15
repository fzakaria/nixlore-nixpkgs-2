From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: add JCEF support
Date: Thu, 15 Dec 2022 10:03:10 +0000
Message-ID: <196738.c1352823441@nixpkgs.nixlore.dev>
In-Reply-To: <196738@nixpkgs.nixlore.dev>
References: <196738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196738#issuecomment-1352823441
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I run this (using the latest NixOS unstable), I get this error when running Intellij IDEA:
> 
> ![image](https://user-images.githubusercontent.com/1756811/207651591-72748263-970a-4d98-a6ef-6238444518ed.png)
> 
> Do I need to change something else?

I fixed this in [my overlay](https://gitlab.com/genericnerdyusername/jetbrains-updater/), forgot to push changes here
