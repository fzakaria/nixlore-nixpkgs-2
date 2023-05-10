From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Conan 2.0 (`nixos-unstable`)
Date: Wed, 10 May 2023 14:37:35 +0000
Message-ID: <228361.c1542320664@nixpkgs.nixlore.dev>
In-Reply-To: <228361@nixpkgs.nixlore.dev>
References: <228361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228361#issuecomment-1542320664
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work just adding commands_v2/list_test.py to the disabledTestPaths.
@fabaff since you made the change, would you happen to have any insight about it?
