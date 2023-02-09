From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: make sure to not mix python versions
Date: Thu, 09 Feb 2023 11:40:09 +0000
Message-ID: <190560.c1424051150@nixpkgs.nixlore.dev>
In-Reply-To: <190560@nixpkgs.nixlore.dev>
References: <190560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190560#issuecomment-1424051150
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had an idea: should we switch to using `python3Packages.python`?  Or is that not supposed to be used
