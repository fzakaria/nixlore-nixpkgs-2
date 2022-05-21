From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 5.2.5 -> 6.0.1
Date: Sat, 21 May 2022 18:56:48 +0000
Message-ID: <173670.c1133752076@nixpkgs.nixlore.dev>
In-Reply-To: <173670@nixpkgs.nixlore.dev>
References: <173670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173670#issuecomment-1133752076
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi: All those tests I have deactivated are being skipped as they require Internet access. I'd guess, that's the reason for most cases.

I'll think about reporting it upstream to, e.g., allowing those to be skipped automatically. Thanks for your suggestion - and yes, checking why those tests are failing is a PITA.
