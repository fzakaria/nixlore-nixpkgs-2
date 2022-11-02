From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcehut.dispatchsrht: remove
Date: Wed, 02 Nov 2022 02:06:18 +0000
Message-ID: <198592.c1299459875@nixpkgs.nixlore.dev>
In-Reply-To: <198592@nixpkgs.nixlore.dev>
References: <198592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198592#issuecomment-1299459875
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a changelog entry, as well as changed the wording on the removal messages. It used to say See <sourcehut blog post> for more information and alternatives," but we currently don't package those alternatives. Given this, I think it's better to just say "for more information," rather than mention something we don't provide.

@ju1m, thoughts? (I know you're stepping away from maintaining SourceHut in Nixpkgs, but I figured I'd ask -- if you don't have an opinion, that's fine too. :)
