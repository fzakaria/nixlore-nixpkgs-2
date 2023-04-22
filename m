From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: add man pages
Date: Sat, 22 Apr 2023 07:20:59 +0000
Message-ID: <218561.c1518544930@nixpkgs.nixlore.dev>
In-Reply-To: <218561@nixpkgs.nixlore.dev>
References: <218561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218561#issuecomment-1518544930
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to provide a man output.

This is the output it produces:

```
» tree result-man
result-man
└── share
    └── man
        └── man1
            ├── dumpimage.1.gz
            ├── kwboot.1.gz
            ├── mkeficapsule.1.gz
            └── mkimage.1.gz

4 directories, 4 files
```
