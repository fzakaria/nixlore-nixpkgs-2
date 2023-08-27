From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-RFC] maintainer-list: add raitobezarius supportedArchitecture
Date: Sun, 27 Aug 2023 21:51:56 +0000
Message-ID: <251008.c1694770066@nixpkgs.nixlore.dev>
In-Reply-To: <251008@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008#issuecomment-1694770066
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some package groups are easily maintained cross platform and others are very hard to.

Erm, if a package is easy to maintain on a platform where you cannot even run it to test, that sounds like the platform list for maintainers will never be looked up because it will work or break on all platforms together?

Sure, there are some exotic cases, but I guess we can start with putting comments in the relevant packages, and once there are examples, they can be considered for v2.
