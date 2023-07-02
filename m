From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/fetchgit: fails with repository containing submodules when enabling `leaveGitDir` and `fetchSubmodules`
Date: Sun, 02 Jul 2023 14:03:21 +0000
Message-ID: <240797.c1616673892@nixpkgs.nixlore.dev>
In-Reply-To: <240797@nixpkgs.nixlore.dev>
References: <240797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240797#issuecomment-1616673892
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be triggered by #238733, if you revert it does it work?
