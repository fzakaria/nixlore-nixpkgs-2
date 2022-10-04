From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: fix build on darwin
Date: Tue, 04 Oct 2022 12:30:16 +0000
Message-ID: <194312.r1129839540@nixpkgs.nixlore.dev>
In-Reply-To: <194312@nixpkgs.nixlore.dev>
References: <194312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194312#pullrequestreview-1129839540
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM if parted is only required for linux (not darwin) the optional with isDarwin is fine. :+1:

Reviewed-by: makefu <makefu@users.noreply.github.com>
