From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: init at 89.0.2-1
Date: Sat, 03 Jul 2021 16:25:44 +0000
Message-ID: <129081.c873433049@nixpkgs.nixlore.dev>
In-Reply-To: <129081@nixpkgs.nixlore.dev>
References: <129081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129081#issuecomment-873433049
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also where did you see that librefox requires glibc 2.33?
> 
> > see https://gitlab.com/librewolf-community/browser/arch/-/blob/master/PKGBUILD, I am against merging this. I think we should build it ourselves. It does not seem very hard.
> 
> The same should also be done for GNU Icecat which i saw that @dan4ik605743 has also made a PR for.

And then why. There it is normally made from a binary. Not appimage. autopatchelfhook successfully completed
