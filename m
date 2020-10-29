From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openssh: 8.3p1 -> 8.4p1
Date: Thu, 29 Oct 2020 03:16:02 +0000
Message-ID: <99959.c718332666@nixpkgs.nixlore.dev>
In-Reply-To: <99959@nixpkgs.nixlore.dev>
References: <99959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99959#issuecomment-718332666
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for integrating the GSSAPI patch. Would still prefer to not mark `hpnSupport` as broken but instead give those users an older version as we always did before https://github.com/NixOS/nixpkgs/pull/90264.
