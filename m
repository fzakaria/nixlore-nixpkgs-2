From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 21:16:32 +0000
Message-ID: <248547.c1977470603@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1977470603
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we can always remove the patch...

I can't see a world in which this gets added, packages/projects starts to depend on it, and then it gets removed. It really looks like a one-way street to me.

From my perspective, @ oxij has done everything right. But I'm still in favor of getting consensus from members.
