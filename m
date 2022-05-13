From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn 3.11.1 couldn't find acceptable executables for nmcli
Date: Fri, 13 May 2022 19:51:09 +0000
Message-ID: <172831.c1126407076@nixpkgs.nixlore.dev>
In-Reply-To: <172831@nixpkgs.nixlore.dev>
References: <172831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172831#issuecomment-1126407076
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I figured you probably meant propagatedBuildInputs but I'm not super clear on the difference so I tried both)

Don't worry, that confirms I'm on the same boat with you, lol.

Taking a better look at the error code, and running the command provided by @Artturin, `python3Packages.protonvpn-nm-cli` should be fixed instead. I will post it later today.
