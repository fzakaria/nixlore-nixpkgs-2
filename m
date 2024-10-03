From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Thu, 03 Oct 2024 13:52:56 +0000
Message-ID: <217119.c2391485710@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2391485710
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because there is nothing actionable for us to do. We're not even blocked on something, there is nothing on the horizon that could help alleviate this issue. Tracking issues that we cannot do anything about is not a good use of our time. Leaving issues open despite them not being actionable is also confusing.

If this were to be "fixed" on the kernel side in the future, it'd be introduced to our kernels as part of the regular flow of updates anyways, so there would still be nothing actionable for us even in that case.

As mentioned, if someone does come up with something that is actionable for us, we can always re-open and then focus on getting that path to work.
