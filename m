From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86videointel: Use the `crocus` and `iris` DRI drivers
Date: Thu, 07 Jul 2022 20:55:09 +0000
Message-ID: <180523.c1178217293@nixpkgs.nixlore.dev>
In-Reply-To: <180523@nixpkgs.nixlore.dev>
References: <180523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180523#issuecomment-1178217293
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks good to me, more people should be aware crocus and iris exists and benefit from it.
> 
> But, are you aware that most distros (e.g.: Debian, Ubuntu, Fedora) [and even KDE](https://community.kde.org/Plasma/5.9_Errata#Intel_GPUs) abandoned xf86-video-intel in favor of the mature and standard modesetting driver, right?

We do use the modesetting driver by default, though.
