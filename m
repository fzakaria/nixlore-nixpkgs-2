From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Fri, 19 Nov 2021 10:19:11 +0000
Message-ID: <146583.c973939419@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-973939419
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so does this also mean that these llvm packages should be in mesa's depsHostHost rather than its buildInputs?
