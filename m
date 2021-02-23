From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: fix tests
Date: Tue, 23 Feb 2021 00:41:43 +0000
Message-ID: <113849.c783783462@nixpkgs.nixlore.dev>
In-Reply-To: <113849@nixpkgs.nixlore.dev>
References: <113849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113849#issuecomment-783783462
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I whiffed this a bit. I tried both porting/updating to 0.11.1 and also porting this patch (though I didn't put much effort into this second part), but the 0.11.1 update will be... annoying. It's probably better to backport that existing patch to 0.10 and put it here, and I'll merge it I guess?

If you can't get to this I can probably try it myself sometime in the next few days...
