From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden_rs: 1.17.0 -> 1.18.0
Date: Wed, 27 Jan 2021 17:37:04 +0000
Message-ID: <109737.c768452510@nixpkgs.nixlore.dev>
In-Reply-To: <109737@nixpkgs.nixlore.dev>
References: <109737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109737#issuecomment-768452510
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Config values can now be defined in a file, use <CONFIG_NAME>_FILE to point to it.` might be useful in the module.

NixOS test currently doesn't succeed, but fails on master as well.
