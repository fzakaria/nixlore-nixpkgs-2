From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix build on x86_64-darwin
Date: Tue, 18 Apr 2023 17:50:32 +0000
Message-ID: <226812.r1390653679@nixpkgs.nixlore.dev>
In-Reply-To: <226812@nixpkgs.nixlore.dev>
References: <226812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226812#pullrequestreview-1390653679
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 226812` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- OVMFFull
- OVMFFull.fd

  2 packages built:

- OVMF
- OVMF.fd

Doesn't work on aarch64-darwin unfortunately but that's a separate issue.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
