From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs / steam / steam-run can't run 32-bit game
Date: Sat, 19 Feb 2022 11:38:29 +0000
Message-ID: <160619.c1045997466@nixpkgs.nixlore.dev>
In-Reply-To: <160619@nixpkgs.nixlore.dev>
References: <160619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160619#issuecomment-1045997466
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work at all for me. I tried to run it with Steam as "non-steam game" but nothing changed. The game writes 
```
SDL video target is 'x11'
SDL video target is 'x11'
Failed to create SDL window: Couldn't find matching GLX visual
```
I think I didn't give you enough information. 
This is the game that I try to run: https://drive.google.com/file/d/1E5pxf_8UxrHNbJHP6yPlJ6DhKhggjAnh/view?usp=sharing
This is my pc configuration: https://drive.google.com/file/d/1qused7qt35_CfEKdf4sDGL4TOTQgLH0y/view?usp=sharing
This it my nixos configuration: https://drive.google.com/file/d/1HeW7mz1hvIr5mhjPZNoYCh2QO3XCdZz-/view?usp=sharing
