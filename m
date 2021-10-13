From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: 2.6.1 -> 2.6.3
Date: Wed, 13 Oct 2021 09:22:35 +0000
Message-ID: <141241.c942103854@nixpkgs.nixlore.dev>
In-Reply-To: <141241@nixpkgs.nixlore.dev>
References: <141241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141241#issuecomment-942103854
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symbolic link `lib/libyices.so.2.6` is broken. This breaks `maude`.
