From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Fri, 01 Nov 2024 21:41:20 +0000
Message-ID: <241356.c2452629476@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-2452629476
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like there is not much interest to fix this installation method as for most people it's easier to install using from a bootable installer instead. I don't think this issue will gain that much attention any time soon, and the best thing to do is probably to ensure that this issue is discoverable, that it's installation method is not well-supported, and that the workaround to this gets highlighted.

Instead of trying to fix this, I probably still recommend using a NixOS installer image.

I would welcome any ideas on how to achieve the above.
