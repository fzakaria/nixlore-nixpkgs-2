From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add AppImage derivation
Date: Fri, 17 Feb 2023 12:55:28 +0000
Message-ID: <207081.c1434609921@nixpkgs.nixlore.dev>
In-Reply-To: <207081@nixpkgs.nixlore.dev>
References: <207081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207081#issuecomment-1434609921
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is only done if there is a real difference and the compiled binary cannot match the precompiled one. Is that the case here?

The pre compiled binary only exists for x86_64-linux. The app compiles and runs on aarch64 but there is no app image.
