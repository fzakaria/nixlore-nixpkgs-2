From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tensorflow-bin_2: 2.1.0 -> 2.3.0
Date: Sat, 03 Oct 2020 01:31:07 +0000
Message-ID: <98522.c703023668@nixpkgs.nixlore.dev>
In-Reply-To: <98522@nixpkgs.nixlore.dev>
References: <98522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98522#issuecomment-703023668
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    # TODO(mihaimaruseac): numpy 1.19.0 has ABI breakage
    # https://github.com/numpy/numpy/pull/15355
```

PR seems merged, not sure but possibly fixed in the next tensorflow release

Only other option is a revert
