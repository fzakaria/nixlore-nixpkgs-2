From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix substituteInPlace on darwin
Date: Sat, 21 May 2022 06:42:20 +0000
Message-ID: <173817.c1133548769@nixpkgs.nixlore.dev>
In-Reply-To: <173817@nixpkgs.nixlore.dev>
References: <173817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173817#issuecomment-1133548769
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While ofborg timeouts it gets past `patchPhase` on x86_64-darwin.
