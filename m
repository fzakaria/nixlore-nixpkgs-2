From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libint: enable cmake build
Date: Fri, 06 Aug 2021 11:49:21 +0000
Message-ID: <132879.c894205673@nixpkgs.nixlore.dev>
In-Reply-To: <132879@nixpkgs.nixlore.dev>
References: <132879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132879#issuecomment-894205673
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also sounds perfectly reasonable. Building with CMake could still be wort a try, though. I guess there is a good chances that libint 2.7 onwards could remove autotools-based builds for the second step, as they already declared it deprecated.
