From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 15:07:42 +0000
Message-ID: <246447.c1671592531@nixpkgs.nixlore.dev>
In-Reply-To: <246447@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#issuecomment-1671592531
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bump. Builds fine. Behavior looks great after a few minutes of testing on my private instance. Vids that were failing a couple hours ago now work consistently so it seems like this week's fix is having good effect.

Result of `nixpkgs-review pr 246447` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- invidious
