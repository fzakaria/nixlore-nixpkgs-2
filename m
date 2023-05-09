From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord 0.0.26 -> 0.0.27
Date: Tue, 09 May 2023 19:40:23 +0000
Message-ID: <230924.c1540790936@nixpkgs.nixlore.dev>
In-Reply-To: <230924@nixpkgs.nixlore.dev>
References: <230924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230924#issuecomment-1540790936
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And discord is one of those programs that is 100% non-functional without updates. That's why I made this PR.

Nixpkgs ships with a script that should work around that though: https://github.com/NixOS/nixpkgs/blob/11a10a9c49cecb543a9dfe57f2dd2c9b75d93ad6/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py
