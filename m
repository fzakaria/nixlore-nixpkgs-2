From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: enable tests
Date: Mon, 25 Apr 2022 19:28:13 +0000
Message-ID: <169051.c1108955075@nixpkgs.nixlore.dev>
In-Reply-To: <169051@nixpkgs.nixlore.dev>
References: <169051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169051#issuecomment-1108955075
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_write_disk_hardlink`

Betcha the filesystem hydra's macs run on (zfs?) doesn't support this in some way.
