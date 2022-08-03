From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jabref: File open dialog results in crash due to missing GSettings schema path
Date: Wed, 03 Aug 2022 12:29:01 +0000
Message-ID: <184857.c1203885140@nixpkgs.nixlore.dev>
In-Reply-To: <184857@nixpkgs.nixlore.dev>
References: <184857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184857#issuecomment-1203885140
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to reproduce these issues do `XDG_DATA_DIRS= *command*` to empty XDG_DATA_DIRS
