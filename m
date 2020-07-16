From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: Fix build flags
Date: Thu, 16 Jul 2020 08:34:34 +0000
Message-ID: <93128.c659250719@nixpkgs.nixlore.dev>
In-Reply-To: <93128@nixpkgs.nixlore.dev>
References: <93128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93128#issuecomment-659250719
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra is quiet, might be worthwhile merging this to master so we aren't waiting for the next staging cycle?

I don't think that it's a good idea to merge something with ~1000 rebuilds into `master`.

@vcunat would it be possible to merge this into `staging-next` to speed this up a bit as soon as this PR is approved by more folks?
