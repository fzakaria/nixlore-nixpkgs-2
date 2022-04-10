From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Sun, 10 Apr 2022 17:01:53 +0000
Message-ID: <166605.c1094327851@nixpkgs.nixlore.dev>
In-Reply-To: <166605@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#issuecomment-1094327851
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin looks like this is due to python being removed in nixpkgs (instead we need `python2` there)
