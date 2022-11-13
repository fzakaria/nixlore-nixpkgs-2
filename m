From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM resets selected session type on DE updates
Date: Sun, 13 Nov 2022 09:39:58 +0000
Message-ID: <200942.c1312686714@nixpkgs.nixlore.dev>
In-Reply-To: <200942@nixpkgs.nixlore.dev>
References: <200942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200942#issuecomment-1312686714
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, setting defaultSession does work, thank you! I completely forgot about that option. While it may not fix this issue, it's probably closest to what I actually want.
