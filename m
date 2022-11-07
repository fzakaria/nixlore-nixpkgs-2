From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrepl: 0.5.0 -> 0.6.0
Date: Mon, 07 Nov 2022 23:03:37 +0000
Message-ID: <200094.c1306341458@nixpkgs.nixlore.dev>
In-Reply-To: <200094@nixpkgs.nixlore.dev>
References: <200094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200094#issuecomment-1306341458
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test fails, looks like it needs to be updated for this version?

Might be able to drop the go 1.18 override as well? c8412d00f175ca87e4eeb8d54dcbc43bc5fc50b2
