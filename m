From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual: Don't render Contributing section
Date: Tue, 18 Jul 2023 08:22:43 +0000
Message-ID: <244056.c1639747312@nixpkgs.nixlore.dev>
In-Reply-To: <244056@nixpkgs.nixlore.dev>
References: <244056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244056#issuecomment-1639747312
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil @proofconstruction @zmitchell thanks a lot for these thoughtful arguments. That's why I love this place.

How about we make [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) the entry point for contribution guides, where we provide overview and guidance for navigating the code; link to that from [`README.md`](https://github.com/NixOS/nixpkgs/blob/master/README.md); and also link there from the manual and leave a note that amounts to

>  contributors definitely need to know how to navigate GitHub and git, otherwise they can't contribute [effectively].

and provide links to tutorials?

I would put particular emphasis on phrasing it compassionately. We *have* to state the fact that you have to gain some proficiency with the tools that are carrying this project – for better or worse – if you want to make a meaningful contribution (and we can't afford to teach you all of that), but also that we're not doing that for gatekeeping.

Related: https://github.com/NixOS/nixpkgs/issues/184971
