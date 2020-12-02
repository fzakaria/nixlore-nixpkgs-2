From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Wed, 02 Dec 2020 15:04:36 +0000
Message-ID: <104401.c737287090@nixpkgs.nixlore.dev>
In-Reply-To: <104401@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#issuecomment-737287090
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends. If you don't have to load external data (ex. for building simple sites, or for prototyping or reworking a bunch of existing pages) it's surprisingly powerful. If you prefer I can remove the second commit though.
