From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: 0.6.21 -> 0.6.23
Date: Fri, 21 Jul 2023 02:27:46 +0000
Message-ID: <244454.c1644899897@nixpkgs.nixlore.dev>
In-Reply-To: <244454@nixpkgs.nixlore.dev>
References: <244454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244454#issuecomment-1644899897
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the patch from @emilazy it also builds on aarch64-darwin.

Tried running but when I open up localhost:3000 I get `Error: EACCES: permission denied, mkdir '/var/lib/homepage-dashboard'`.
