From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Wed, 05 May 2021 16:35:20 +0000
Message-ID: <99132.c832837724@nixpkgs.nixlore.dev>
In-Reply-To: <99132@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#issuecomment-832837724
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm this broke my config with an infinite recursion error in like 5 different places and debugging it seems too hard :<

(I'll try to investigate when I can but just reverting locally for now)
