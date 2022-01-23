From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [staging-next] Fix meson builds
Date: Sun, 23 Jan 2022 01:55:13 +0000
Message-ID: <156192.c1019394398@nixpkgs.nixlore.dev>
In-Reply-To: <156192@nixpkgs.nixlore.dev>
References: <156192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156192#issuecomment-1019394398
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed `The following builds were skipped because they don't evaluate on x86_64-linux: lipfprint-tod`. Not sure why, builds fine locally.

...ah, that would be because I typed `lip` instead of `lip` (EDIT: oh my god fingers come on) 🙃
@ofborg build libfprint-tod
