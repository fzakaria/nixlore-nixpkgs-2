From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix buildVimPlugin to use pname instead of name
Date: Tue, 04 Oct 2022 10:39:22 +0000
Message-ID: <194065.c1266750070@nixpkgs.nixlore.dev>
In-Reply-To: <194065@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065#issuecomment-1266750070
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is this what we want? change the API of the function to take `pname` and not `name`?
