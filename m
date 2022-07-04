From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Mon, 04 Jul 2022 10:31:18 +0000
Message-ID: <125354.c1173650533@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1173650533
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're tired of this mess and just want the damn fan to spin, you can simply short-circuit the MOSFET at the top-right:
![image](https://user-images.githubusercontent.com/720864/177136956-b67304ae-3d89-459c-8f3b-c4fc0cede7bd.png)
