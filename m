From: "wkordalski" <wkordalski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd: keyboard specific configuration
Date: Sat, 08 Jul 2023 10:55:39 +0000
Message-ID: <241867.c1627108719@nixpkgs.nixlore.dev>
In-Reply-To: <241867@nixpkgs.nixlore.dev>
References: <241867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241867#issuecomment-1627108719
X-GitHub-Login: wkordalski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks very much!

> Is it the same as "default.conf" but with a different "id" section?

Exactly. The format of all conf files is the same. Each file specifies different `ids` to match different keyboards.
