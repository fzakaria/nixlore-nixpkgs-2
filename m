From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nawk: 20220122 -> 20230909
Date: Sun, 10 Sep 2023 20:18:58 +0000
Message-ID: <254438.r1618907249@nixpkgs.nixlore.dev>
In-Reply-To: <254438@nixpkgs.nixlore.dev>
References: <254438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254438#pullrequestreview-1618907249
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A bit of modernization:

- Use `installManPage` from `installShellFiles` to install nawk manpage.
