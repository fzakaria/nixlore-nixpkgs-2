From: "rongxuanhong" <rongxuanhong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build gcc9.4 due to signal 11 (Segmentation fault)
Date: Sun, 05 Dec 2021 11:46:23 +0000
Message-ID: <148391.c986214964@nixpkgs.nixlore.dev>
In-Reply-To: <148391@nixpkgs.nixlore.dev>
References: <148391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148391#issuecomment-986214964
X-GitHub-Login: rongxuanhong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have done the same experiment on `x86_64-linux` platform，it built the default `gcc10`  through bootstrap ，and it has nothing problem，so，is there a possibility of a bug for bootstapping the default `gcc9` on `aarch64-linux`？
