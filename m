From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orjson: init at 3.6.3
Date: Wed, 15 Sep 2021 16:14:19 +0000
Message-ID: <137969.c920161632@nixpkgs.nixlore.dev>
In-Reply-To: <137969@nixpkgs.nixlore.dev>
References: <137969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137969#issuecomment-920161632
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit message should probably say `python3Packages.orjson` instead of `orjson`, ofborg is not building anything
@ofborg build python3Packages.orjson
