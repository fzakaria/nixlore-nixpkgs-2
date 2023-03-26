From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdp-tools: 1.2.9 -> 1.3.1
Date: Sun, 26 Mar 2023 16:46:58 +0000
Message-ID: <222033.c1484154717@nixpkgs.nixlore.dev>
In-Reply-To: <222033@nixpkgs.nixlore.dev>
References: <222033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222033#issuecomment-1484154717
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best way is not to specify a hash (or one that doesn't match anything).  The subsequent failure will tell you the actual hash.  Yeah, I know it's not ideal.
