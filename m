From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: editorconfig fixes
Date: Thu, 27 Aug 2020 19:48:09 +0000
Message-ID: <96438.c682155641@nixpkgs.nixlore.dev>
In-Reply-To: <96438@nixpkgs.nixlore.dev>
References: <96438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96438#issuecomment-682155641
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the rebuilds are from script blocks having their extra whitespace truncated

LGTM

for @FRidh 's suggestion (notification of format standardization), I think that's separate from the python modules getting cleaned up (this PR)
