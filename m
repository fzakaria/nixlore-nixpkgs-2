From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom: 8.2 -> 9, picom-next: unstable-2021-11-19 -> unstable-2022-02-05
Date: Sun, 06 Feb 2022 19:32:11 +0000
Message-ID: <158386.c1030898511@nixpkgs.nixlore.dev>
In-Reply-To: <158386@nixpkgs.nixlore.dev>
References: <158386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158386#issuecomment-1030898511
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So initially I had issues with it crashing with `Failed to get GLX context`

Rolling back to v8.2 also didn't work too well. Restarting on v9 fresh worked fine though

I've also been doing a lot of meddling with my nvidia prime settings this weekend so I'd appreciate some other testers trying it out :)


not tried picom-next
