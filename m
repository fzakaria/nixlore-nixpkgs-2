From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Tue, 27 Oct 2020 12:09:22 +0000
Message-ID: <98455.c717199857@nixpkgs.nixlore.dev>
In-Reply-To: <98455@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#issuecomment-717199857
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was broken by 733acfa140d5b73bc69c53c4ebd90ccc5f281f0e . It is now rebased against current `master` with modifications to support the `zfs allow` calls from 733acfa140d5b73bc69c53c4ebd90ccc5f281f0e
