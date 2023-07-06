From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch submodules in parallel
Date: Thu, 06 Jul 2023 13:43:31 +0000
Message-ID: <238733.c1623707503@nixpkgs.nixlore.dev>
In-Reply-To: <238733@nixpkgs.nixlore.dev>
References: <238733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238733#issuecomment-1623707503
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we backport this to 23.05? It's not as much a breaking change as it seems. And we do have [fodwatch](https://tapesoftware.net/fodwatch/) monitoring FODs now.
