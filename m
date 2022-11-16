From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nimble refresh throws errors about invalid certificates
Date: Wed, 16 Nov 2022 17:24:20 +0000
Message-ID: <201456.c1317385247@nixpkgs.nixlore.dev>
In-Reply-To: <201456@nixpkgs.nixlore.dev>
References: <201456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201456#issuecomment-1317385247
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider this an upstream problem and they should link instead of using `dlload` at runtime. Patches on our side are still welcome.
