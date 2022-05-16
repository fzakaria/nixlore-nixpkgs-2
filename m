From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2022-03-16 -> unstable-2022-05-04
Date: Mon, 16 May 2022 19:22:08 +0000
Message-ID: <167195.c1128047419@nixpkgs.nixlore.dev>
In-Reply-To: <167195@nixpkgs.nixlore.dev>
References: <167195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167195#issuecomment-1128047419
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like lsquic got fixed with a downgrade to GCC 10 by @squalus in https://github.com/NixOS/nixpkgs/pull/172782, which is now causing merge conflicts. @schnusch What do you think is the better solution here?
