From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: 1.3.2 -> 1.3.3
Date: Sat, 01 May 2021 19:56:20 +0000
Message-ID: <121423.c830685897@nixpkgs.nixlore.dev>
In-Reply-To: <121423@nixpkgs.nixlore.dev>
References: <121423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121423#issuecomment-830685897
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that at least `nixosTests.cage` still succeeds (not entirely sure if that uses `libglvnd` though).
**Edit:** Should be fine. I've used the newer WIP Sway test to be sure.
