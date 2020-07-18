From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snap7: init at 1.4.2
Date: Sat, 18 Jul 2020 09:38:31 +0000
Message-ID: <92880.c660457110@nixpkgs.nixlore.dev>
In-Reply-To: <92880@nixpkgs.nixlore.dev>
References: <92880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92880#issuecomment-660457110
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new dev output is not correctly populated:
```
/nix/store/4xazmlc1sk2q8mjfqnqcsslkinhw907i-snap7-1.4.2-dev
├── include
│   └── include
└── nix-support
    └── propagated-build-inputs
```
