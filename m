From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.2.9 -> 2.2.10
Date: Tue, 15 Nov 2022 11:18:23 +0000
Message-ID: <200994.c1315166862@nixpkgs.nixlore.dev>
In-Reply-To: <200994@nixpkgs.nixlore.dev>
References: <200994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200994#issuecomment-1315166862
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Indeed, I'm on Linux x86_64 and can confirm that sbcl builds now. There are warnings `patchelf: wrong ELF type` on which I cannot judge their importance. In any case, the `sbcl` binary starts up just fine.
