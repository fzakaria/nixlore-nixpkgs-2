From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: fix hardwired reference to /usr/bin/file in configure
Date: Thu, 31 Mar 2022 08:08:35 +0000
Message-ID: <166539.c1084240724@nixpkgs.nixlore.dev>
In-Reply-To: <166539@nixpkgs.nixlore.dev>
References: <166539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166539#issuecomment-1084240724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, the same problem happens elsewhere.

I need to fix this at the source, in libtool.
