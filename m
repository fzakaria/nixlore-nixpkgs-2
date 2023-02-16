From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add AppImage derivation
Date: Thu, 16 Feb 2023 22:07:23 +0000
Message-ID: <207081.c1433781133@nixpkgs.nixlore.dev>
In-Reply-To: <207081@nixpkgs.nixlore.dev>
References: <207081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207081#issuecomment-1433781133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I respect @SuperSandro2000's opinion, but my preference would be to have two separate packages. There are many examples of source built versus release binaries in nixpkgs, and I would personally prefer to not use appimages if possible.

That is only done if there is a real difference and the compiled binary cannot match the precompiled one. Is that the case here?
