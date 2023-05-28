From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang16Stdenv: init
Date: Sun, 28 May 2023 09:55:56 +0000
Message-ID: <231269.c1566055529@nixpkgs.nixlore.dev>
In-Reply-To: <231269@nixpkgs.nixlore.dev>
References: <231269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231269#issuecomment-1566055529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my! `clang*Stdenv` were aliases, while `darwin.apple_sdk_11_0.clang*Stdenv` were not. Should this be fixed?
