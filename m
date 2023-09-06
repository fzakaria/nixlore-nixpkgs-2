From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv: collision not ignored with `ignoreCollisions` when a file collides with 2 directories
Date: Wed, 06 Sep 2023 15:19:36 +0000
Message-ID: <253644.c1708588374@nixpkgs.nixlore.dev>
In-Reply-To: <253644@nixpkgs.nixlore.dev>
References: <253644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253644#issuecomment-1708588374
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda can you please detail what would be the expected outcome? what should be picked when multiple conflicting files race for the same path?
