From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build linux-headers on armv6l
Date: Sun, 03 Jan 2021 17:01:02 +0000
Message-ID: <107386.c753646169@nixpkgs.nixlore.dev>
In-Reply-To: <107386@nixpkgs.nixlore.dev>
References: <107386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107386#issuecomment-753646169
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a mess! I guess the patch fixes some relocations breaks others. If we could make minimal programs for both that would be nice, but that's a lot of work.
