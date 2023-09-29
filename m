From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update vim plugins
Date: Fri, 29 Sep 2023 22:13:41 +0000
Message-ID: <257125.c1741540188@nixpkgs.nixlore.dev>
In-Reply-To: <257125@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125#issuecomment-1741540188
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the update script doesn't update hashes of rust dependencies sadly so you need to fix the sourcegraph's one to pass nixpkgs-review (a great tool if you've never heard of it)
