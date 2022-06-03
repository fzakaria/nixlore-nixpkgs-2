From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidoc: remove
Date: Fri, 03 Jun 2022 11:54:55 +0000
Message-ID: <176087.c1145887437@nixpkgs.nixlore.dev>
In-Reply-To: <176087@nixpkgs.nixlore.dev>
References: <176087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176087#issuecomment-1145887437
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some digging, this was only used in libdigidocpp itself, and dropped in https://github.com/NixOS/nixpkgs/pull/133994#issuecomment-925738780 due to https://github.com/open-eid/libdigidocpp/pull/393.
