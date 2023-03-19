From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: don't embed timestamps into PE files to improve determinism
Date: Sun, 19 Mar 2023 00:20:31 +0000
Message-ID: <221913.c1475044772@nixpkgs.nixlore.dev>
In-Reply-To: <221913@nixpkgs.nixlore.dev>
References: <221913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221913#issuecomment-1475044772
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not enough. Requires fixing `strip` as well.
