From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Sat, 24 Jul 2021 06:23:14 +0000
Message-ID: <131118.c886007450@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-886007450
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m Oh, wasn't aware of that PR. That looks like a lot of good work that solves some of my issues. I find it a bit funny with all the hardening but still exposing pool wide permissions :wink: 

But I'll try that out now on my systems. Then I can merge it and rebase my permission changes based on that work when it's on master. That PR by itself is a big improvement as it is.
