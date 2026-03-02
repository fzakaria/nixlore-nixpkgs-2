From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add dependencies of ReplayGain plugin
Date: Mon, 02 Mar 2026 16:00:49 +0000
Message-ID: <255222.c3985272341@nixpkgs.nixlore.dev>
In-Reply-To: <255222@nixpkgs.nixlore.dev>
References: <255222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255222#issuecomment-3985272341
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, that’s the obvious case against doing this.

“I don't see the point”—the case for it is ergonomics, the efficiency of sharing a common configuration, and reducing brittleness by explicitly declaring dependencies.

We weigh the cases for vs. against and decide what action to take based on our shared goals and preferences. I understand *both* arguments and predicted that this option would be a net benefit. It sounds like you would have the opposite conclusion, which is fine; much of this is subjective. I do however encourage you to try to *understand* different views before dismissing them.
