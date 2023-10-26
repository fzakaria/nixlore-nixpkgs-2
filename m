From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.15.2 -> 1.17.5
Date: Thu, 26 Oct 2023 16:25:54 +0000
Message-ID: <254708.c1781451093@nixpkgs.nixlore.dev>
In-Reply-To: <254708@nixpkgs.nixlore.dev>
References: <254708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254708#issuecomment-1781451093
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, it's breaking llvm on aarch64-darwin

I think the error is actually due to LLVM not building.

Did you locally merge this PR with current staging?
