From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: little cleanup
Date: Tue, 13 Dec 2022 13:28:14 +0000
Message-ID: <204848.c1348546788@nixpkgs.nixlore.dev>
In-Reply-To: <204848@nixpkgs.nixlore.dev>
References: <204848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204848#issuecomment-1348546788
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the failure on Darwin?

It's unrelated. `llvm` does not depend on `boehmgc`.
