From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-watch: 7.6.1 -> 7.7.2
Date: Sat, 01 May 2021 03:46:06 +0000
Message-ID: <121347.c830510780@nixpkgs.nixlore.dev>
In-Reply-To: <121347@nixpkgs.nixlore.dev>
References: <121347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121347#issuecomment-830510780
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing on darwin due to missing libiconv.
I wonder if there is a way to add a commit to this PR.
Or is the only way to just make a similar PR and add the relevant commit?
