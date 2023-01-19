From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: use dummy store for XML conversion
Date: Thu, 19 Jan 2023 21:16:47 +0000
Message-ID: <211648.c1397620639@nixpkgs.nixlore.dev>
In-Reply-To: <211648@nixpkgs.nixlore.dev>
References: <211648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211648#issuecomment-1397620639
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not at all, I don't think anyone has reported an issue like https://github.com/nix-community/home-manager/issues/3605 in nixpkgs.

that's good at least. though thinking about the home-manager pr as it is, removing optionsXML is probably going to cause some disruption :slightly_frowning_face: guess we'll have to live with that, the removal of docbook is going to disrupt things one way or other.

> I definitely want to review that soon :heart:

:heart: can't wait to be done with docbook :grimacing: 

> (How did you find this PR so fast sweat_smile? Are you watching `topic: nixos` or something?)

no, just coincidence. we check the pull request list occasionally when we're bored, and this time you came up first :D
