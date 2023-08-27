From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Fix the chromedriver version
Date: Sun, 27 Aug 2023 21:41:19 +0000
Message-ID: <251760.c1694768359@nixpkgs.nixlore.dev>
In-Reply-To: <251760@nixpkgs.nixlore.dev>
References: <251760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251760#issuecomment-1694768359
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, for the future: Feel free to ask such questions then ;)

Will do!

> I noticed your PRs and really like/appreciate them but didn't get around to reviewing and merging them

I mean thats totally fine, I feel somewhat comfortable bumping the stable / ungoogled channel for the usual security updates at this point. That said I'm definitely not quite as knowledgeable about the nixpkgs setup yet and would probably need help in more complicated scenarios.

> I never intended to maintain Chromium but had to take over as we needed a new maintainer and I got too impatient waiting for security updates

Well I honestly never quite intended to maintain ungoogled-chromium either, I just wanted updates for my Arch install back then :^)

> I lack the time to maintain it properly since I finished studying and I'm trying to reduce my involvement for a while now

Very understandable, just maintaining ungoogled-chromium itself is pretty demanding (sifting through hundreds of mails after a few days of inactivity). I think I found my corner with chromium maintenance here though and I will (at least) try to limit myself to chromium and chromium related packages to keep the workload somewhat sane.

As said in the beginning I will definitely keep the packages up to date and in the longer term also look into improving tooling, tests, etc.
