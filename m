From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark failing to build packages in 20.09 as broken
Date: Fri, 23 Oct 2020 17:47:55 +0000
Message-ID: <100111.c715484251@nixpkgs.nixlore.dev>
In-Reply-To: <100111@nixpkgs.nixlore.dev>
References: <100111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100111#issuecomment-715484251
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If they are in nixpkgs-maintainers ofborg should handle it.

ofborg only requests reviews from a maximum of 9 people; else, it skips this. So, maybe not.

https://github.com/NixOS/ofborg/blob/cc18d6626ce93c4b8310d5b72a88a73bec1e1466/ofborg/src/tasks/eval/nixpkgs.rs#L590
