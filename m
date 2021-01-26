From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3-dmenu-desktop no longer works
Date: Tue, 26 Jan 2021 16:26:31 +0000
Message-ID: <110852.c767661014@nixpkgs.nixlore.dev>
In-Reply-To: <110852@nixpkgs.nixlore.dev>
References: <110852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110852#issuecomment-767661014
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

I'm not able to reproduce this problem on aa8868c7cca

``` 
$ nix-shell -p j4-dmenu-desktop --run i3-dmenu-desktop
[{"success":true}]
```

Was able to start `mpv`
