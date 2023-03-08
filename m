From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby builds with modifications have mysterious build behaviour
Date: Wed, 08 Mar 2023 04:05:27 +0000
Message-ID: <220095.c1459389757@nixpkgs.nixlore.dev>
In-Reply-To: <220095@nixpkgs.nixlore.dev>
References: <220095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220095#issuecomment-1459389757
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be the same if I change any native input `bison` -> `autoreconfHook`  breaks it too. I'm very confused.
