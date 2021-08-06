From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/gitea: use gitea to refresh hooks and keys
Date: Fri, 06 Aug 2021 09:28:41 +0000
Message-ID: <129861.c894132755@nixpkgs.nixlore.dev>
In-Reply-To: <129861@nixpkgs.nixlore.dev>
References: <129861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129861#issuecomment-894132755
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This effectively breaks the setup of fresh gitea instances: https://hydra.nixos.org/build/149593826

Going to revert now as I'm working on the new gitea update anyways.
