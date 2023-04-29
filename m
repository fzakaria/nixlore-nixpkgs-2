From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wandb: disable more tests
Date: Sat, 29 Apr 2023 16:35:04 +0000
Message-ID: <228803.c1528825306@nixpkgs.nixlore.dev>
In-Reply-To: <228803@nixpkgs.nixlore.dev>
References: <228803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228803#issuecomment-1528825306
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.wandb python310Packages.wandb.passthru.tests
