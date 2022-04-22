From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: remove perl enableThreading=false override from stage1
Date: Fri, 22 Apr 2022 15:46:32 +0000
Message-ID: <169746.c1106641452@nixpkgs.nixlore.dev>
In-Reply-To: <169746@nixpkgs.nixlore.dev>
References: <169746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169746#issuecomment-1106641452
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general we want less files in bootstrap rather than more, but since it's there already anyway, why not use it. Is it in _all_ bootstrap packages?
