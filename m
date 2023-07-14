From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add support for multiple configuration in different files
Date: Fri, 14 Jul 2023 22:07:55 +0000
Message-ID: <243271.r1531106259@nixpkgs.nixlore.dev>
In-Reply-To: <243271@nixpkgs.nixlore.dev>
References: <243271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243271#pullrequestreview-1531106259
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should also add `mkRemovedOptionModule`s for those that went away, with a note on how to get the old behavior back.
