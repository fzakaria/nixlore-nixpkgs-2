From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: add patches required for target musl
Date: Fri, 30 Oct 2020 18:04:34 +0000
Message-ID: <101189.c719711760@nixpkgs.nixlore.dev>
In-Reply-To: <101189@nixpkgs.nixlore.dev>
References: <101189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101189#issuecomment-719711760
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @dtzWill . I don't see gcc 10 in https://github.com/richfelker/musl-cross-make/tree/master/patches, so I would assume no. For that particular problem I was investigating the patch I needed was already upstream in gcc 10 for example.

Good point about bumping to 1.2.1, I might try that in the project I'm experimenting with.
