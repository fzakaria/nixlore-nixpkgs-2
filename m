From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: stabilize USB EHCI
Date: Wed, 11 May 2022 20:05:48 +0000
Message-ID: <172070.r969930006@nixpkgs.nixlore.dev>
In-Reply-To: <172070@nixpkgs.nixlore.dev>
References: <172070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172070#pullrequestreview-969930006
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The explanation and patch make sense to me. Since it resolves the issue for you when reproducing and others have encountered the same issue (here and elsewhere), I think it makes sense to go for it and see if this improves the situation for us (in the longer term).

Hopefully it'll also be picked up on the mailing list, but I've no clue how busy it is and how well managed the process for qemu is.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
