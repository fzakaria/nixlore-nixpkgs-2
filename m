From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: only move dev tools to dev output
Date: Tue, 06 Dec 2022 00:39:02 +0000
Message-ID: <202625.c1338492041@nixpkgs.nixlore.dev>
In-Reply-To: <202625@nixpkgs.nixlore.dev>
References: <202625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202625#issuecomment-1338492041
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build qt6.qtbase qt6.qtbase.passthru.tests qt6.qttools qt6.qttools.passthru.tests
