From: "Michcioperz" <Michcioperz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: Fix statedirectory issue after upgrade
Date: Thu, 28 Jul 2022 19:09:46 +0000
Message-ID: <182744.c1198532151@nixpkgs.nixlore.dev>
In-Reply-To: <182744@nixpkgs.nixlore.dev>
References: <182744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182744#issuecomment-1198532151
X-GitHub-Login: Michcioperz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experimented before with using webroot in store, and the least I know is that thumbnail of ongoing livestream is being written into webroot on a repeating interval. I don't know if anything else is, because once I discovered that Owncast was complaining about it I gave up on the idea.
