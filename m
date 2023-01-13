From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.1 -> 5.2, readline: 8.1 -> 8.2
Date: Fri, 13 Jan 2023 04:24:05 +0000
Message-ID: <207083.c1381300620@nixpkgs.nixlore.dev>
In-Reply-To: <207083@nixpkgs.nixlore.dev>
References: <207083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207083#issuecomment-1381300620
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `pkgsStatic.bash`.  Fix is https://github.com/NixOS/nixpkgs/pull/210480.
