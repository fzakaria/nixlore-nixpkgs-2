From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: enable static build
Date: Sat, 16 Jul 2022 20:08:37 +0000
Message-ID: <181754.c1186280814@nixpkgs.nixlore.dev>
In-Reply-To: <181754@nixpkgs.nixlore.dev>
References: <181754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181754#issuecomment-1186280814
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This commit](https://github.com/NixOS/nixpkgs/commit/f52263ced0937e72453e7fbce9fefb5f425f650b) that has come to use `stdenv.targetPlatform.isStatic` might be helpful.
