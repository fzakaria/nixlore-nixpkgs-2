From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 1.9.9.1419 -> 1.9.9.1428
Date: Fri, 07 Apr 2023 00:40:11 +0000
Message-ID: <224887.c1499794651@nixpkgs.nixlore.dev>
In-Reply-To: <224887@nixpkgs.nixlore.dev>
References: <224887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224887#issuecomment-1499794651
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script assumes it is run from the root of the nixpkgs tree

I saw that section in the manual, but I looked at a dozen or so existing examples for inspiration and I think they all made this same assumption. In different ways of course. :)

I'd be happy to modify the script if someone has a good path-neutral suggestion.
