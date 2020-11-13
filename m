From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.5 -> 5.9.8
Date: Fri, 13 Nov 2020 09:24:11 +0000
Message-ID: <103575.c726651997@nixpkgs.nixlore.dev>
In-Reply-To: <103575@nixpkgs.nixlore.dev>
References: <103575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103575#issuecomment-726651997
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah `fetchurl` works differently from `fetchFromGitHub` and friends then? Looks like the hash depends on the value of `url`...
