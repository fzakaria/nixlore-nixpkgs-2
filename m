From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlang 0.2.2 is broken
Date: Mon, 26 Jul 2021 03:07:58 +0000
Message-ID: <131539.c886336900@nixpkgs.nixlore.dev>
In-Reply-To: <131539@nixpkgs.nixlore.dev>
References: <131539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131539#issuecomment-886336900
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the only proper solution is running it from Git source. Libraries are bound to shells and FHS, though.
https://github.com/vlang/v/issues/10449#issuecomment-860280627
