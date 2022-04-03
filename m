From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: support cross compile
Date: Sun, 03 Apr 2022 19:42:42 +0000
Message-ID: <167062.c1086935299@nixpkgs.nixlore.dev>
In-Reply-To: <167062@nixpkgs.nixlore.dev>
References: <167062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167062#issuecomment-1086935299
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, there's a problem with this - `bin/.mosh-wrapped` now has an unpatched perl shebang line.
