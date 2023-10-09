From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: 1.1.1 -> 2.0.0
Date: Mon, 09 Oct 2023 17:15:22 +0000
Message-ID: <258838.c1753378460@nixpkgs.nixlore.dev>
In-Reply-To: <258838@nixpkgs.nixlore.dev>
References: <258838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258838#issuecomment-1753378460
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream adopted CMake's `BUILD_TESTING` option, `cmakeFlags` must be updated too.
