From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: More robust handling of kodi webserver assets
Date: Sun, 24 Apr 2022 00:37:57 +0000
Message-ID: <163966.c1107673937@nixpkgs.nixlore.dev>
In-Reply-To: <163966@nixpkgs.nixlore.dev>
References: <163966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163966#issuecomment-1107673937
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Time to merge?

You're probably not asking me, but in case you are: this is ok to merge from my perspective. I've been running this happily for the last few weeks. For the record @minijackson is totally correct: I tried to use `fetchpatch`, but unfortunately the commit I made against kodi `master` doesn't apply against kodi 19.4 =(
