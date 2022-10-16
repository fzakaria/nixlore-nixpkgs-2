From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gdb: disable werror
Date: Sun, 16 Oct 2022 14:48:34 +0000
Message-ID: <196068.r1143302922@nixpkgs.nixlore.dev>
In-Reply-To: <196068@nixpkgs.nixlore.dev>
References: <196068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196068#pullrequestreview-1143302922
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi,

Thanks for doing this!

`-Werror` should indeed not be used for packaging.

Built and tested locally, this all LGTM.

Reviewed-by: lsix <lsix@users.noreply.github.com>
