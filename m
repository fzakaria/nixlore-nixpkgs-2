From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAL gives wrong include and libs path with pkg-config
Date: Thu, 08 Sep 2022 15:29:14 +0000
Message-ID: <167528.c1240876988@nixpkgs.nixlore.dev>
In-Reply-To: <167528@nixpkgs.nixlore.dev>
References: <167528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167528#issuecomment-1240876988
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not to update it to 1.22.2 rather than patching? thinking

looks like it was already done. i added a commit removing the patch in https://github.com/NixOS/nixpkgs/pull/172347
