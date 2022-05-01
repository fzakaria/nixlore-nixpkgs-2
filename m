From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: fix cross compile
Date: Sun, 01 May 2022 06:24:27 +0000
Message-ID: <171095.c1114146602@nixpkgs.nixlore.dev>
In-Reply-To: <171095@nixpkgs.nixlore.dev>
References: <171095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171095#issuecomment-1114146602
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `makeWrapper` should be in `nativeBuildInputs` in the first place.
