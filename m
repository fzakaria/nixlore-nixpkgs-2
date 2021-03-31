From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 0.14.3 -> 0.14.4
Date: Wed, 31 Mar 2021 02:28:48 +0000
Message-ID: <118054.c810710219@nixpkgs.nixlore.dev>
In-Reply-To: <118054@nixpkgs.nixlore.dev>
References: <118054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118054#issuecomment-810710219
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, here is the culprit

= note: ld: library not found for -liconv
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
