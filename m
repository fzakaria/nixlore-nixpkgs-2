From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Wed, 04 Jan 2023 01:41:40 +0000
Message-ID: <171972.c1370396313@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1370396313
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am surprised that this GitHub issue has seen activity again, but yeah the problem really is everywhere.
I honestly didn't think about the possibility of an 'unwrapper', that sounds like a surprisingly good solution, even if admittedly weird-feeling.
As much as it feels like there should be some fundamentally better solution, an unwrapper would at least *work*.
