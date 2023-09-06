From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv: collision not ignored with `ignoreCollisions` when a file collides with 2 directories
Date: Wed, 06 Sep 2023 15:28:27 +0000
Message-ID: <253644.c1708608899@nixpkgs.nixlore.dev>
In-Reply-To: <253644@nixpkgs.nixlore.dev>
References: <253644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253644#issuecomment-1708608899
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whichever one comes first in `paths`, which should be the same as file-file collisions
