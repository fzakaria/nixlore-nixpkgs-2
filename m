From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Sun, 19 Feb 2023 22:44:32 +0000
Message-ID: <206288.c1436118038@nixpkgs.nixlore.dev>
In-Reply-To: <206288@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288#issuecomment-1436118038
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skykanin Yes, that's expected. Otherwise the Fleet binaries are need to be patched or sufficient environment needs to be provided(e.g. LD_LIBRARY_PATH and etc.)
