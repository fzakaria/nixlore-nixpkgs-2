From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix stagesNative
Date: Sun, 02 Jul 2023 12:05:36 +0000
Message-ID: <241025.c1616621749@nixpkgs.nixlore.dev>
In-Reply-To: <241025@nixpkgs.nixlore.dev>
References: <241025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241025#issuecomment-1616621749
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah you need to apply the diff I posted in the PR description. I hit that because I'm trying to create a new bootstrap stdenv based on `stagesNative` like `stagesNix`.
