From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Sun, 03 Apr 2022 21:31:49 +0000
Message-ID: <166605.c1086953704@nixpkgs.nixlore.dev>
In-Reply-To: <166605@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#issuecomment-1086953704
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just ran into the issue where `deadnix` doesn't remove `patch`, strange. I'll drop the commit for `patch` in this PR.
