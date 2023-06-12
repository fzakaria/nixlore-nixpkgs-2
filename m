From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kamilalisp: init at 0.2
Date: Mon, 12 Jun 2023 08:40:52 +0000
Message-ID: <236816.c1586860434@nixpkgs.nixlore.dev>
In-Reply-To: <236816@nixpkgs.nixlore.dev>
References: <236816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236816#issuecomment-1586860434
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't this be built from sources?

It uses maven, as far as I could tell that is very non trivial to build with nix. I couldn't find any examples of it being done in nixpkgs, and my attempts getting it to work all failed. 

Also, the build time was, in my limited testing (not with nix), very long.
