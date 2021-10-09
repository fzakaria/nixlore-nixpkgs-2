From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] Revert "python39: 3.9.6 -> 3.9.7"
Date: Sat, 09 Oct 2021 16:58:11 +0000
Message-ID: <141105.c939327606@nixpkgs.nixlore.dev>
In-Reply-To: <141105@nixpkgs.nixlore.dev>
References: <141105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141105#issuecomment-939327606
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be able to apply https://github.com/python/cpython/commit/c967bd523caabb05bf5988449487d7c1717f3ac6 instead of reverting.
