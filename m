From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musikcube is failing to build on missing libsystemd
Date: Fri, 13 May 2022 08:07:50 +0000
Message-ID: <172818.c1125772374@nixpkgs.nixlore.dev>
In-Reply-To: <172818@nixpkgs.nixlore.dev>
References: <172818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172818#issuecomment-1125772374
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bisect found the error started with 037ec9ab0d7fc633ce95660f2a33432d4398654e from PR #168173
