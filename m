From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix build on aarch64-darwin
Date: Thu, 12 Aug 2021 21:48:13 +0000
Message-ID: <133579.c897989858@nixpkgs.nixlore.dev>
In-Reply-To: <133579@nixpkgs.nixlore.dev>
References: <133579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133579#issuecomment-897989858
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use lib.optionalString
