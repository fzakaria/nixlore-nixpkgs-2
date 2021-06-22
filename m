From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: pass pname and version as is
Date: Tue, 22 Jun 2021 00:18:25 +0000
Message-ID: <127658.c865430258@nixpkgs.nixlore.dev>
In-Reply-To: <127658@nixpkgs.nixlore.dev>
References: <127658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127658#issuecomment-865430258
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I'm just curious, but could you give an example of how this fixes a package?  For example, when doing a static or cross build, what is an example of what a package `name` looked like before this change?  What does it look like now with this change?
