From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 11 with libc++ does not work
Date: Mon, 27 Nov 2023 14:20:56 +0000
Message-ID: <120727.c1827928169@nixpkgs.nixlore.dev>
In-Reply-To: <120727@nixpkgs.nixlore.dev>
References: <120727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120727#issuecomment-1827928169
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @ivan-tkatchev :wave: 

Are you still experiencing this issue? I tried to reproduce it with `nix-shell -p llvmPackages_11.libcxxStdenv` and then seems to build fine for me. If you think the problem has been solved by now, would you mind closing this issue?

(I'm going through older issues to see what can be triaged. If you still experience this issue then don't mind me).
