From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meta: replace predicates with pattern over elaborated platform
Date: Sat, 28 Jan 2023 19:43:19 +0000
Message-ID: <212939.c1407472002@nixpkgs.nixlore.dev>
In-Reply-To: <212939@nixpkgs.nixlore.dev>
References: <212939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212939#issuecomment-1407472002
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm basically resigned to not being able to put `isStatic` into `platforms`/`badPlatforms` at this point, so this is fine with me.  ~Would be cool if we could figure out how to express it as a pattern though.~  <ins>Oh wait, you did!  Awesome!</ins>
