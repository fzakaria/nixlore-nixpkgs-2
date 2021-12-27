From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matplotlib-inline: Don't depend on matplotlib -> smaller ipython closure
Date: Mon, 27 Dec 2021 19:37:56 +0000
Message-ID: <151253.c1001714972@nixpkgs.nixlore.dev>
In-Reply-To: <151253@nixpkgs.nixlore.dev>
References: <151253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151253#issuecomment-1001714972
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> conflicts :(

Ok, rebased on staging!
If that helps (with long CI / ...) I can split the PR in two, so we can merge the change with massive rebuilds in a PR, without worrying about conflicts, and then the notes in another PR (no CI wait time)
