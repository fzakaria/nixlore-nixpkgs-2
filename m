From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: init at 2.0.3
Date: Mon, 20 Mar 2023 10:43:11 +0000
Message-ID: <222162.c1475995422@nixpkgs.nixlore.dev>
In-Reply-To: <222162@nixpkgs.nixlore.dev>
References: <222162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222162#issuecomment-1475995422
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of their tests shell out to docker. I'll try to cherry-pick the ones that work without so we have at least some test coverage
