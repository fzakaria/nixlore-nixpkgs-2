From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppImage-run segfaults on LittleWeeb (problem with electron-based appimages?)
Date: Fri, 20 Oct 2023 20:23:18 +0000
Message-ID: <109576.c1773348576@nixpkgs.nixlore.dev>
In-Reply-To: <109576@nixpkgs.nixlore.dev>
References: <109576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109576#issuecomment-1773348576
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, i think that step is working now?
```sh
appimage-run LittleWeeb-0.4.0.292.AppImage
Uncompress LittleWeeb-0.4.0.292.AppImage of type 02 @ offset 100024
[================================================================================================================|] 3218/3218 100%
LittleWeeb-0.4.0.292.AppImage is now installed in /home/kiara/.cache/appimage-run/c9246f61809181e7a3cd7fab6feae86f42cac68a5120eb397ea6c2168aa9c306
```

doesn't boot for me after, but yeah.
