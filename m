From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Wed, 21 Dec 2022 13:23:33 +0000
Message-ID: <204125.c1361308512@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1361308512
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 rusticl is still pretty experimental upstream; especially on ARC. If it doesn't work, that's a problem we can fix later (if it's on us to fix at all).

If you don't feel comfortable with it, we could even disable it by default and leave proper rusticl enablement for later. It's great to already have the flag in now for testing; you've already done more than enough for a mere version bump PR IMO.
