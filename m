From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Wed, 06 Sep 2023 14:07:18 +0000
Message-ID: <253261.c1708445095@nixpkgs.nixlore.dev>
In-Reply-To: <253261@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#issuecomment-1708445095
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't want more `pkgs*`. It doesn't logically make sense we are mixing package sets together like this; we should have never done it this way.
