From: "headius" <headius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Tue, 06 Apr 2021 21:25:47 +0000
Message-ID: <116758.c814449804@nixpkgs.nixlore.dev>
In-Reply-To: <116758@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#issuecomment-814449804
X-GitHub-Login: headius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria Ok let me know if you find anything (or if you don't but need to). We should be producing reproducible binaries but there may be timestamps for some generated files that muck up the hash. That is difficult to fix.
