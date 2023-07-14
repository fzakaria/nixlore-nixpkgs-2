From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: fix initrd-fstab generation for bind mounts
Date: Fri, 14 Jul 2023 02:31:18 +0000
Message-ID: <185089.c1635177333@nixpkgs.nixlore.dev>
In-Reply-To: <185089@nixpkgs.nixlore.dev>
References: <185089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185089#issuecomment-1635177333
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder for myself: revert this once https://github.com/systemd/systemd/pull/28385 hits systemd-stable.
