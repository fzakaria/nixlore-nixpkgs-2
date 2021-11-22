From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "wireguard-tools: allow system resolvconf implementation if available"
Date: Mon, 22 Nov 2021 23:45:37 +0000
Message-ID: <147062.r813123021@nixpkgs.nixlore.dev>
In-Reply-To: <147062@nixpkgs.nixlore.dev>
References: <147062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147062#pullrequestreview-813123021
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd like to await other feedback, but considering that this broke someone's use-case and the author of this packages strongly advises against it, I'm :+1: 

Also, as a reminder, we should check if this is now in release-21.11 (branch-off was yesterday in my tz), if that's the case and we revert, it should happen there as well.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
