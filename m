From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnftnl: Enable parallel building. Disable -fortify when cross-compiling with Clang
Date: Wed, 04 Dec 2024 19:30:18 +0000
Message-ID: <195975.c2518387536@nixpkgs.nixlore.dev>
In-Reply-To: <195975@nixpkgs.nixlore.dev>
References: <195975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195975#issuecomment-2518387536
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer seems to be an issue on current master, and the package builds quick enough even without parallel building.
