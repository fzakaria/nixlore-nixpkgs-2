From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Sun, 24 Apr 2022 13:32:05 +0000
Message-ID: <170042.c1107842835@nixpkgs.nixlore.dev>
In-Reply-To: <170042@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#issuecomment-1107842835
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests also fail in the `pkgsMusl` case. Don't know if we should do something about that too.
