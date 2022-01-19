From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Wed, 19 Jan 2022 15:19:13 +0000
Message-ID: <145767.c1016571508@nixpkgs.nixlore.dev>
In-Reply-To: <145767@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#issuecomment-1016571508
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work as a drop-in replacement, like in the screenshot below:

![Screenshot from 2022-01-20 00-10-27](https://user-images.githubusercontent.com/7343721/150158757-01357377-ecc5-4803-850f-dcf667ead706.png)

But if there are problems, I'll create a new PR to go back to using non-variable fonts. Does using a non-variable variant of Noto CJK fix your problem?
