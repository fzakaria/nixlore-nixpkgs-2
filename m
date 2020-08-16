From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitoxide: init at 0.3.0
Date: Sun, 16 Aug 2020 16:54:17 +0000
Message-ID: <95418.c674550295@nixpkgs.nixlore.dev>
In-Reply-To: <95418@nixpkgs.nixlore.dev>
References: <95418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95418#issuecomment-674550295
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be stuck at the darwin check, after inspecting https://monitoring.nix.ci/d/000000002/ofborg?orgId=1&refresh=10s I think that is because there is currently no builder for darwin.
