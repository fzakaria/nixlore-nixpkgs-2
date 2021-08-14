From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libyamlcpp: 0.6.3 -> 0.7.0
Date: Sat, 14 Aug 2021 12:49:28 +0000
Message-ID: <133921.c898890339@nixpkgs.nixlore.dev>
In-Reply-To: <133921@nixpkgs.nixlore.dev>
References: <133921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133921#issuecomment-898890339
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I added the scons & mongodb fixes to this PR as they shows up while running nixpkgs-review. The patches should not introduce any rebuilds but fix builds of packages that didn't have working builds before.
