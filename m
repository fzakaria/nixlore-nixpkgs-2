From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wandb: disable more tests
Date: Sat, 25 Feb 2023 18:57:57 +0000
Message-ID: <218304.c1445182241@nixpkgs.nixlore.dev>
In-Reply-To: <218304@nixpkgs.nixlore.dev>
References: <218304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218304#issuecomment-1445182241
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.wandb python310Packages.wandb.passthru.tests
