From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-23.05 -> spotdl
Date: Sun, 25 Jun 2023 19:29:19 +0000
Message-ID: <239733.c1606228989@nixpkgs.nixlore.dev>
In-Reply-To: <239733@nixpkgs.nixlore.dev>
References: <239733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239733#issuecomment-1606228989
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test doesn't fail if spotdl is built using `yt-dlp` version `2023-06-21` from this nixpkgs commit `https://github.com/NixOS/nixpkgs/commit/e9210dc5980ea699c910feb85a9e7fdce796531b`, I'm not sure if this is an upstream issue with spotdl while using newer yt-dlp versions (newer than `2023-06-21`).
