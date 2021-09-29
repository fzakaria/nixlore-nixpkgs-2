From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Wed, 29 Sep 2021 12:24:27 +0000
Message-ID: <135877.c930126276@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-930126276
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks unstable-small since it removes `makeWrapper` from `nativeBuildInputs`

My bad, I missed that while rebasing on current master. Should I open a new PR with this fix?
