From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2 master doesn't compile, threads deps needed
Date: Sat, 31 Oct 2020 22:20:28 +0000
Message-ID: <102275.c719995537@nixpkgs.nixlore.dev>
In-Reply-To: <102275@nixpkgs.nixlore.dev>
References: <102275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102275#issuecomment-719995537
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like I was mistaken, the gtk3 update has been done a few days ago on the `master` branch, although my recent merge of dev9 requires libpcap to be built-in and that still seems to fail, I'll see if I can fix that.
