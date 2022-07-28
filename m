From: "serenova" <serenova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: openGL does not work with Nvidia GPUs
Date: Thu, 28 Jul 2022 12:16:15 +0000
Message-ID: <164436.c1198063366@nixpkgs.nixlore.dev>
In-Reply-To: <164436@nixpkgs.nixlore.dev>
References: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436#issuecomment-1198063366
X-GitHub-Login: serenova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to downgrade to the proprietary Nvidia 470 driver (downgrade from 515).

I now get a black screen in the VM rather than an error message. So kind of progress but not actually progress. But there may be something to it. I may try other Nvidia drivers to see if any of them work. The Nouveau drivers didn't work at all for this despite some suggestions I saw elsewhere that suggested it.
