From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: More robust handling of kodi webserver assets
Date: Wed, 13 Apr 2022 20:38:16 +0000
Message-ID: <163966.c1098465287@nixpkgs.nixlore.dev>
In-Reply-To: <163966@nixpkgs.nixlore.dev>
References: <163966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163966#issuecomment-1098465287
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we `fetchpatch` instead so we don't have to maintain this patch in our source tree?
