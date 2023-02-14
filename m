From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: retroarchFull - build failure of libretro-picodrive-unstable-2022-12-20
Date: Tue, 14 Feb 2023 05:53:11 +0000
Message-ID: <213793.c1429160135@nixpkgs.nixlore.dev>
In-Reply-To: <213793@nixpkgs.nixlore.dev>
References: <213793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213793#issuecomment-1429160135
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping the picodrive version to commit b2d43acfbc288038749d8a8fdfbcb0474568e043 (current latest) fixes compilation for me. I don't know if that's all the changes needed so not posting a PR, but otherwise should be an easy fix now.

@thiagokokada
