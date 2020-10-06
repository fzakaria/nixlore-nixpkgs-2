From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: shotcut-19.12.31: 1 advisory [5.9]
Date: Tue, 06 Oct 2020 17:18:46 +0000
Message-ID: <99851.c704426013@nixpkgs.nixlore.dev>
In-Reply-To: <99851@nixpkgs.nixlore.dev>
References: <99851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99851#issuecomment-704426013
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could
- ignore this (built-in upgrader does not make much sense in nix anyway);
- patch the vulnerability; or
- upgrade (#99879)
