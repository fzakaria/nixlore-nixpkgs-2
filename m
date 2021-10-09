From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale doesn't work when cross-compiled (for armv6/raspi0)
Date: Sat, 09 Oct 2021 23:12:55 +0000
Message-ID: <111251.c939374471@nixpkgs.nixlore.dev>
In-Reply-To: <111251@nixpkgs.nixlore.dev>
References: <111251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111251#issuecomment-939374471
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if there was ever a tracking issue for the root cause, but this is solved.

Now if only Tailscale used kernel wireguard and didn't eat up a noticeable amount of CPU on these devices...
