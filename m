From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkvtoolnix: 51.0.0 -> 53.0.0
Date: Mon, 08 Feb 2021 13:46:07 +0000
Message-ID: <112384.c775161468@nixpkgs.nixlore.dev>
In-Reply-To: <112384@nixpkgs.nixlore.dev>
References: <112384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112384#issuecomment-775161468
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ryantm any idea why would @r-ryantm stop updating this package? It used to work until recently.

Failed to build. Error msg: 
```
** The internal version of the libEBML library is supposed to be used,
*** but it was not found in "lib/libebml. If this is a clone from the
*** git repository then submodules have to be initialized with the
*** following two commands:
***
*** git submodule init
*** git submodule update
```

More details at https://r.ryantm/log/
