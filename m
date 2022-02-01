From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Steam] Dota fails to launch after Jan 31 update
Date: Tue, 01 Feb 2022 01:05:05 +0000
Message-ID: <157614.c1026376215@nixpkgs.nixlore.dev>
In-Reply-To: <157614@nixpkgs.nixlore.dev>
References: <157614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157614#issuecomment-1026376215
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right now, we use `LD_LIBRARY_PATH` to make steam happy. However, it's a big hammer.
