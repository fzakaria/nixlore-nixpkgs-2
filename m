From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: don't enable LTO on darwin
Date: Fri, 07 May 2021 18:38:36 +0000
Message-ID: <122058.c834682372@nixpkgs.nixlore.dev>
In-Reply-To: <122058@nixpkgs.nixlore.dev>
References: <122058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122058#issuecomment-834682372
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is setting `$LD_LIBRARY_PATH` instead of prepending to it problematic?
