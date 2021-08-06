From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: warn if buildFlags is used
Date: Fri, 06 Aug 2021 02:20:39 +0000
Message-ID: <132845.c893953973@nixpkgs.nixlore.dev>
In-Reply-To: <132845@nixpkgs.nixlore.dev>
References: <132845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132845#issuecomment-893953973
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot `lib.warn` breaks eval.
