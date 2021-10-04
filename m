From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Mon, 04 Oct 2021 09:22:45 +0000
Message-ID: <139864.c933303933@nixpkgs.nixlore.dev>
In-Reply-To: <139864@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#issuecomment-933303933
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests succeeded :tada: So we should probably just extend `/etc/crypttab` setup and add this to `all-tests.nix`.
