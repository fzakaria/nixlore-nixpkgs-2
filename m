From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclc fails with llvm 14 due to missing header from opencl
Date: Tue, 29 Nov 2022 19:16:16 +0000
Message-ID: <203526.c1331174355@nixpkgs.nixlore.dev>
In-Reply-To: <203526@nixpkgs.nixlore.dev>
References: <203526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203526#issuecomment-1331174355
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe @jljusten @oxij @TilCreator @akitaki have a clue? I'm not using it, I just marked it broken for darwin :).

First thing that comes to mind is that a dependency (opencl) is somehow missing, maybe?
