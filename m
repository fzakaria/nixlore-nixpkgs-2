From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix go runtime dependency
Date: Sun, 05 Feb 2023 02:57:49 +0000
Message-ID: <214659.c1416908448@nixpkgs.nixlore.dev>
In-Reply-To: <214659@nixpkgs.nixlore.dev>
References: <214659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214659#issuecomment-1416908448
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also took the opportunity to sort the growing dependency packages.

https://github.com/NixOS/nixpkgs/blob/644498bcf92ef13b73784b1964da054be758a013/doc/contributing/coding-conventions.chapter.md?plain=1#L199

I'd drop the sort commit so goflags can be fixed quickly.
