From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libreoffice-fresh: 7.4.2.3 -> 7.5.2.2
Date: Wed, 22 Mar 2023 11:19:02 +0000
Message-ID: <221192.c1479380715@nixpkgs.nixlore.dev>
In-Reply-To: <221192@nixpkgs.nixlore.dev>
References: <221192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221192#issuecomment-1479380715
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid it seems to be a problem with the unwrapped derivation. The wrapped derivation doesn't have split outputs..
