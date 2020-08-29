From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnspython: reintroduce version 1.16.0, fix electrum build
Date: Sat, 29 Aug 2020 17:27:41 +0000
Message-ID: <96596.c683319365@nixpkgs.nixlore.dev>
In-Reply-To: <96596@nixpkgs.nixlore.dev>
References: <96596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96596#issuecomment-683319365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we would prefer to keep python-modules as "coherent" as possible, please put the version override in electrum, an example can be found: #96481
