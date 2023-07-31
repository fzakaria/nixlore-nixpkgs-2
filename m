From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcodes: build from source
Date: Mon, 31 Jul 2023 18:36:15 +0000
Message-ID: <245205.r1555516609@nixpkgs.nixlore.dev>
In-Reply-To: <245205@nixpkgs.nixlore.dev>
References: <245205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245205#pullrequestreview-1555516609
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
error: hash mismatch in fixed-output derivation '/nix/store/ing2sqh1gb6l17jznyf0gcdyzh9pwy85-PromiseKit-1c296a8.drv':
         specified: sha256-iJvejh0bsYEZlixllcbNWjYti8Rh1lSJGF1xZr39ZgU=
            got:    sha256-zRxA++Pz/d79i023duA5047wsCqxUaExaevJqhxpk24=
```
