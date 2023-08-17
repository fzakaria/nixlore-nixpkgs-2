From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: optionally disable overriding fileSystems
Date: Thu, 17 Aug 2023 15:47:56 +0000
Message-ID: <238847.c1682516394@nixpkgs.nixlore.dev>
In-Reply-To: <238847@nixpkgs.nixlore.dev>
References: <238847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238847#issuecomment-1682516394
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how should we proceed with this? Do you want to add a job to the `python-test-refactoring` Hydra jobset to ensure there are no breaking changes in this PR?
