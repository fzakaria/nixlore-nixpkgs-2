From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 14 Nov 2023 08:38:32 +0000
Message-ID: <239722.c1809756035@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1809756035
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for all of the different opinions and the long discussions @Stunkymonkey. Since I'm not quite sure about the sort variants (see https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1392183443), and you really only needed `allUnique` anyways, how about just limiting this PR to just `allUnique`. That's gonna be consistent with `unique` as I mentioned [here](https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1648559905). I could merge it then, and we can have the discussion on the sorted variants in another PR. Would that be okay with you?
