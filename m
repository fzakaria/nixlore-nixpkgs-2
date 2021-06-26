From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.5 -> 2.8.0
Date: Sat, 26 Jun 2021 17:07:35 +0000
Message-ID: <128219.c869031011@nixpkgs.nixlore.dev>
In-Reply-To: <128219@nixpkgs.nixlore.dev>
References: <128219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128219#issuecomment-869031011
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the "full" tarball is actually just the git clone with fetchsubmodules, then we should definitely use fetchFromGItHub instead.
