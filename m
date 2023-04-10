From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.class_group_vdf: Bump MACOSX_DEPLOYMENT_TARGET to fix build
Date: Mon, 10 Apr 2023 22:55:42 +0000
Message-ID: <225260.c1502437827@nixpkgs.nixlore.dev>
In-Reply-To: <225260@nixpkgs.nixlore.dev>
References: <225260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225260#issuecomment-1502437827
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ anmonteiro tried this on aarch64-darwin but reported that it didn't build anything.

```
% find result/ -name '*.cma'
result//lib/ocaml/4.14.1/site-lib/class_group_vdf/class_group_vdf.cma
```

Weird
