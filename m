From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: pass verbose flag from stage-1
Date: Sun, 30 Jan 2022 21:03:02 +0000
Message-ID: <157403.c1025230471@nixpkgs.nixlore.dev>
In-Reply-To: <157403@nixpkgs.nixlore.dev>
References: <157403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157403#issuecomment-1025230471
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h Yes, this PR passes `verbose` flag from `stage-1`, in #155622 it reads `boot.initrd.verbose` one more time.
