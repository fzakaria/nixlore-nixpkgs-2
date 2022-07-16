From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2.2.3 -> 2.2.4; workaround webkit sandbox crash
Date: Sat, 16 Jul 2022 12:32:20 +0000
Message-ID: <180238.c1186173130@nixpkgs.nixlore.dev>
In-Reply-To: <180238@nixpkgs.nixlore.dev>
References: <180238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180238#issuecomment-1186173130
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce my issue on a second system, but at this point it feels like it's a general issue with 2.2.4 on my hardware/system/pin. Since I'm using a local build anyway I'd say go ahead and merge this. Pretty sure it will help lots of people who want to try out Nyxt and can't even start it from nix, as it was for me a while ago.
