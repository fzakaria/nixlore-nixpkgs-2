From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: Fix build error on AVX platform
Date: Mon, 07 Nov 2022 18:28:20 +0000
Message-ID: <200003.c1306019250@nixpkgs.nixlore.dev>
In-Reply-To: <200003@nixpkgs.nixlore.dev>
References: <200003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200003#issuecomment-1306019250
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No - as stated, we build this package with WError so this is a build failure on my march=znver3 machine.
