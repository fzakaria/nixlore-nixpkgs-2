From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] squashfsTools: enable strictDeps
Date: Thu, 28 Apr 2022 17:34:14 +0000
Message-ID: <170433.r956822128@nixpkgs.nixlore.dev>
In-Reply-To: <170433@nixpkgs.nixlore.dev>
References: <170433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170433#pullrequestreview-956822128
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

udocker is already broken on hydra: https://hydra.nixos.org/build/174134721

Dependencies look quite safe for cross, don't know of any regressions if strictDeps are set for these.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
