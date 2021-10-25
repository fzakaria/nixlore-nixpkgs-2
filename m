From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MTG Arena Tool
Date: Mon, 25 Oct 2021 15:47:46 +0000
Message-ID: <142257.c951061442@nixpkgs.nixlore.dev>
In-Reply-To: <142257@nixpkgs.nixlore.dev>
References: <142257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142257#issuecomment-951061442
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build this one through AppImage. Although I'm able to build it successfully, it provides the following message when executing it:
```
-> ./result/bin/mtgatool-desktop
APPIMAGE env is not defined, current application is not an AppImage
```

And the application seems to be stuck at looking for updates. Not sure if it is looking through a lot of data, my internet connection sucks ( :) ) or if it's really stuck thanks to the message above.
