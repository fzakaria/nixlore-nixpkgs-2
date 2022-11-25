From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: migrate to wxGTK32
Date: Fri, 25 Nov 2022 15:02:22 +0000
Message-ID: <202773.c1327606546@nixpkgs.nixlore.dev>
In-Reply-To: <202773@nixpkgs.nixlore.dev>
References: <202773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202773#issuecomment-1327606546
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

erlangR24 and erlangR25 didn't build on x86_64-darwin before, so I made this a draft before fixing that.

@ofborg build erlangR23 erlangR24 erlangR25
