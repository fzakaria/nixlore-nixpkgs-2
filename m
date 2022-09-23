From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `definitionsWithLocations` to evaluated options
Date: Fri, 23 Sep 2022 19:06:28 +0000
Message-ID: <189836.r1118933816@nixpkgs.nixlore.dev>
In-Reply-To: <189836@nixpkgs.nixlore.dev>
References: <189836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189836#pullrequestreview-1118933816
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds alright to me, I feel like I could've used such an attribute in the past as well. Sure you can piece it back together from `.files` and `.definitions`, but having it all together simplifies things.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
