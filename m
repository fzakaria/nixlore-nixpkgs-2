From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: allow overriding any args
Date: Fri, 12 May 2023 09:13:11 +0000
Message-ID: <230609.r1424101270@nixpkgs.nixlore.dev>
In-Reply-To: <230609@nixpkgs.nixlore.dev>
References: <230609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230609#pullrequestreview-1424101270
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks okay to me. We really need a good patter for things like this because it happens in multiple places (i.e. multiple versions of emacs) and this only works with some assumptions.

`spotify: Allow overriding any args` -> `spotify: allow overriding any args`

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
