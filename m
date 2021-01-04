From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: improve type-checking and hardening
Date: Mon, 04 Jan 2021 00:07:39 +0000
Message-ID: <97740.c753696864@nixpkgs.nixlore.dev>
In-Reply-To: <97740@nixpkgs.nixlore.dev>
References: <97740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97740#issuecomment-753696864
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I deployed this on my server and it seems to work for the client setup/hidden services. Can you add a changelog entry to `manual/release-notes/rl-2103.xml` regarding privoxy and maybe briefly mention `services.tor.settings`?

@Mic92, thanks for the beta-testing. I've added a release note. A release note about `privoxy` had been already added by the e17d4b05a12fe1b567ef4d55d2f01c23ff48228d commit changing that setup.
