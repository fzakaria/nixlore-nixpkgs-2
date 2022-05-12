From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: remove version 1.12
Date: Thu, 12 May 2022 07:16:21 +0000
Message-ID: <172654.c1124619101@nixpkgs.nixlore.dev>
In-Reply-To: <172654@nixpkgs.nixlore.dev>
References: <172654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172654#issuecomment-1124619101
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could add an entry to `pkgs/top-level/aliases.nix` saying that `flatbuffers_1_12` was removed, if you want. It's something we normally do.
