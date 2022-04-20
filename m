From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Wed, 20 Apr 2022 09:01:03 +0000
Message-ID: <157178.c1103657264@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1103657264
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a stab at rebasing on my side, but first I'm taking the time to look at @austinbutler's changes.

~~Austin, I see you bumped jsoncpp [there](https://github.com/austinbutler/nixpkgs/commit/b42ce5517d1d7d590c27f26e28aa38c70c4faaa5), was there a reason other than getting rid of the patch? (Anything related to linphone?)~~

Edit: Nevermind, I had forgotten about https://github.com/NixOS/nixpkgs/pull/157178#discussion_r830411239
I have removed antlr3_4 from belle-sip's dependencies though
