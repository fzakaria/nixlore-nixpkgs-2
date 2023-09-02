From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-mkswap mkswap binary not available
Date: Sat, 02 Sep 2023 20:13:57 +0000
Message-ID: <252991.c1703927791@nixpkgs.nixlore.dev>
In-Reply-To: <252991@nixpkgs.nixlore.dev>
References: <252991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252991#issuecomment-1703927791
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco this sounds like a recent regression? I assumed this worked at some point, or was it only systemd-makefs (via `fileSystems.autoFormat`?
