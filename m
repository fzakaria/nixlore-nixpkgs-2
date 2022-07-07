From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86videointel: Use the `crocus` and `iris` DRI drivers
Date: Thu, 07 Jul 2022 15:46:35 +0000
Message-ID: <180523.r1031799800@nixpkgs.nixlore.dev>
In-Reply-To: <180523@nixpkgs.nixlore.dev>
References: <180523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180523#pullrequestreview-1031799800
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks good to me, more people should be aware crocus and iris exists and benefit from it.

But, are you aware that most distros (e.g.: Debian, Ubuntu, Fedora) [and even KDE](https://community.kde.org/Plasma/5.9_Errata#Intel_GPUs) abandoned xf86-video-intel in favor of the mature and standard modesetting driver, right?

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
