From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.6.0 -> 1.7.0
Date: Wed, 11 Nov 2020 10:38:45 +0000
Message-ID: <101917.c725346639@nixpkgs.nixlore.dev>
In-Reply-To: <101917@nixpkgs.nixlore.dev>
References: <101917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101917#issuecomment-725346639
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to fix incorrect paths in CMake files.

@ofborg build python37Packages.pytorch python38Packages.pytorch
