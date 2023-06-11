From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: 0.4.5 -> 0.4.7
Date: Sun, 11 Jun 2023 16:23:14 +0000
Message-ID: <103727.c1586236646@nixpkgs.nixlore.dev>
In-Reply-To: <103727@nixpkgs.nixlore.dev>
References: <103727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103727#issuecomment-1586236646
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that this was probably the wrong fix re: mupdf linking errors: see #237199 which addresses the actual root cause of this issue.

Yes, about 3 years late with that comment, not sure if you want to follow up on this or leave it to the current maintainers :-)
