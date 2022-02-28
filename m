From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Mon, 28 Feb 2022 16:45:07 +0000
Message-ID: <156798.c1054450442@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#issuecomment-1054450442
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review @FRidh!

I'm working on the changes you've suggested, using `pathlib.Path` everywhere is quite a big change though, so it's going to take a bit of time to implement properly :smile:
