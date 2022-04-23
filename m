From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sat, 23 Apr 2022 03:43:16 +0000
Message-ID: <169447.c1107351441@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1107351441
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added passthru.tests but then removed it because there is no --version or --help or similar so it fails because it's trying to open the gui.
