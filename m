From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 10 Sep 2023 18:01:41 +0000
Message-ID: <105910.c1712898434@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1712898434
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the less critical part of this PR (`list-generations` #250501) is merged, this is now has the single focus of allowing to switch to a specific generation. This is how I should have done it in the first place, which would have made reviews a lot easier. Sorry for that!

What would be the next possible steps for this one? I have never written a NixOS-test, but maybe I can take a look into them, if that would be something reasonable to push this one forward.
