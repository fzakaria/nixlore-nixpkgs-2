From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] driftnet: 1.1.5 -> 1.3.0
Date: Tue, 29 Dec 2020 09:56:45 +0000
Message-ID: <107870.c752017974@nixpkgs.nixlore.dev>
In-Reply-To: <107870@nixpkgs.nixlore.dev>
References: <107870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107870#issuecomment-752017974
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I can't help with darwin.
> 
> Can you please update the license? `gpl2` is a deprecated license, check if the project uses `gpl2Plus` or `gpl2Only` and change meta.license accordingly. At [first glances](https://github.com/deiv/driftnet/blob/master/COPYING) it looks that it's `gpl2Only`.

I opened an issue https://github.com/deiv/driftnet/issues/32, hopefully the author sees it. If no response, I'll switch it to `gpl2Only`.
