From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: Cross-compilation fix
Date: Sat, 16 Apr 2022 11:35:57 +0000
Message-ID: <168734.c1100645454@nixpkgs.nixlore.dev>
In-Reply-To: <168734@nixpkgs.nixlore.dev>
References: <168734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168734#issuecomment-1100645454
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing it like this helps preventing future regressions since it'll be used more when unconditional
