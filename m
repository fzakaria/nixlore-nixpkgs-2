From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] go: various
Date: Mon, 08 Aug 2022 22:07:15 +0000
Message-ID: <185604.c1208663430@nixpkgs.nixlore.dev>
In-Reply-To: <185604@nixpkgs.nixlore.dev>
References: <185604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185604#issuecomment-1208663430
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some sort of issue that only affects 1.17 on darwin ... not worth the hassle to resolve as 1.17 is EOL and we want to remove it anyway.  I've dropped 1.17 from this PR except for the bootstrap change which needs to be applied to all three versions.
