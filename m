From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Fri, 19 Feb 2021 12:21:44 +0000
Message-ID: <113592.c782041948@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-782041948
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the exact commit that @acowley is using (and on the commit I mentioned above) I get the same error on libgccjit9 but not on libgccjit10. But on both commits I get the same error (on libgccjit9) even without this patch applied.
