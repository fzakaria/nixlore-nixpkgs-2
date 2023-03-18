From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] cachix: 1.1 -> 1.3.1
Date: Sat, 18 Mar 2023 12:34:47 +0000
Message-ID: <221167.c1474838766@nixpkgs.nixlore.dev>
In-Reply-To: <221167@nixpkgs.nixlore.dev>
References: <221167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221167#issuecomment-1474838766
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can provide a way to reproduce this, we'll fix it right away.

We're looking into functional tests for watch-exec to catch these bugs early.

Note that we need to bump Cachix also on stable to make sure it catches up with the backend changes.
