From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Tue, 22 Aug 2023 21:52:33 +0000
Message-ID: <243242.c1688979247@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1688979247
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're not talking about the root fs, then we're talking about two different things.

Yes, you're right. Although I'd like to potentially do that (although as you said we'd need to remove the error when you don't set `fileSystems."/"` first.)
