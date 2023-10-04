From: "SeineEloquenz" <SeineEloquenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium doesn't work
Date: Wed, 04 Oct 2023 15:04:22 +0000
Message-ID: <258836.c1747073516@nixpkgs.nixlore.dev>
In-Reply-To: <258836@nixpkgs.nixlore.dev>
References: <258836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258836#issuecomment-1747073516
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try removing `.config/VSCodium/GPUCache`, this solved the problem for me.
