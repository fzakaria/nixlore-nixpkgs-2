From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Tue, 23 Feb 2021 14:53:24 +0000
Message-ID: <114000.c784258047@nixpkgs.nixlore.dev>
In-Reply-To: <114000@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#issuecomment-784258047
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, the splash screen disappeared, but also it's loading time. It seem a lot faster now.
> 
> The "NixOS" you see shortly at the start is from GRUB. So it boots in BIOS mode.
> 
> Is what you see in the video the expected behavior except not showing the start splash?
> 
> I also have an Nvidia card and will test that too.
> 
> Let me know if i can help with testing anything else.

It is expected behavior, BGRT is a UEFI thing. Nvidia in UEFI would also be helpful.
