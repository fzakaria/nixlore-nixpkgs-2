From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build dri for arm
Date: Thu, 16 Mar 2023 09:07:13 +0000
Message-ID: <221290.c1471563837@nixpkgs.nixlore.dev>
In-Reply-To: <221290@nixpkgs.nixlore.dev>
References: <221290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221290#issuecomment-1471563837
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we could use `stdenv.hostPlatform.isAarch`. (but I don't care really)   Reading: https://github.com/NixOS/nixpkgs/pull/183283#issuecomment-1198335399
