From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Sun, 21 Aug 2022 18:06:57 +0000
Message-ID: <181431.c1221594516@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1221594516
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed possible fix by falling back to old mechanism if libc bits are not present in `nix-support` directory: ~https://github.com/NixOS/nixpkgs/pull/187773~ https://github.com/NixOS/nixpkgs/pull/187777
