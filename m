From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Thu, 29 Sep 2022 23:34:10 +0000
Message-ID: <193600.r1126100544@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#pullrequestreview-1126100544
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given that the only reason it's not is that [the previous hydra evaluator had trouble with it enabled](https://github.com/NixOS/nixpkgs/commit/1bfe8f189bd25de73340635d4e94673000f273ec), I think it should be done.

The evaluator was re-written since.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
