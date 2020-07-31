From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dual-function-keys: init at 1.1.0
Date: Fri, 31 Jul 2020 22:39:31 +0000
Message-ID: <94097.c667414685@nixpkgs.nixlore.dev>
In-Reply-To: <94097@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097#issuecomment-667414685
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The directory layout is not correct. I need to look into this.

```
$ tree /nix/store/fx6mr1q0791aq8ws4jw33hcxmxiji7q5-dual-function-keys-1.1.0
/nix/store/fx6mr1q0791aq8ws4jw33hcxmxiji7q5-dual-function-keys-1.1.0
└── usr
    └── local
        ├── bin
        │   └── dual-function-keys
        └── man
            └── man1
                └── dual-function-keys.1
```
