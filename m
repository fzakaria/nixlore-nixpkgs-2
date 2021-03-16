From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.17.0 -> 0.18.0
Date: Tue, 16 Mar 2021 15:23:05 +0000
Message-ID: <116448.c800358519@nixpkgs.nixlore.dev>
In-Reply-To: <116448@nixpkgs.nixlore.dev>
References: <116448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116448#issuecomment-800358519
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not according to the current trunk.

```
❯ rg cbindgen_min_version
build/moz.configure/bindgen.configure
25:    cbindgen_min_version = Version("0.16.0")
[...]
```
