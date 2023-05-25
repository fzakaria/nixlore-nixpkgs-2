From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Thu, 25 May 2023 19:46:16 +0000
Message-ID: <234034.r1444548657@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#pullrequestreview-1444548657
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. I dont particularly love the "use" prefix but maybe there value in keeping it consistent with the current format, i.e. `opt.directBoot` -> `opt.useDirectBoot`.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
