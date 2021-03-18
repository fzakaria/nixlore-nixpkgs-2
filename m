From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: update llvm on darwin to current
Date: Thu, 18 Mar 2021 09:26:10 +0000
Message-ID: <116700.c801767761@nixpkgs.nixlore.dev>
In-Reply-To: <116700@nixpkgs.nixlore.dev>
References: <116700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116700#issuecomment-801767761
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is pkgs.llvm llvm7? Should we maybe bump that too?

(I'm sometimes seeing errors with bindgen, because of llvm 7)
