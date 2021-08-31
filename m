From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: 7.3.3 -> 7.3.4
Date: Tue, 31 Aug 2021 12:47:27 +0000
Message-ID: <136145.c909204522@nixpkgs.nixlore.dev>
In-Reply-To: <136145@nixpkgs.nixlore.dev>
References: <136145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136145#issuecomment-909204522
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> by the way, are there plans to package the python3 version (https://github.com/OfflineIMAP/offlineimap3)?

I've mostly never bothered out of "my current config works and I need to spend time figuring out what changes with oi3", but because I only really use mutt/oi on my travel laptop I haven't really paid much attention during the pandemic :sweat_smile:.

I'll try and remember to take a look soon if nobody gets to it before me (I don't love packaging python stuff in Nix because I always end up with dependency version issues because we only keep latest for most things)
