From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix zig version overrides for cross
Date: Sat, 22 Apr 2023 19:28:36 +0000
Message-ID: <227663.c1518739418@nixpkgs.nixlore.dev>
In-Reply-To: <227663@nixpkgs.nixlore.dev>
References: <227663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227663#issuecomment-1518739418
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(zig in Nixpkgs doesn't seem to be able of actually cross compiling, so these packages still won't build, but this change makes them slightly closer to building)
