From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Tue, 11 Apr 2023 13:38:38 +0000
Message-ID: <223056.r1379281360@nixpkgs.nixlore.dev>
In-Reply-To: <223056@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#pullrequestreview-1379281360
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's working perfectly.

I removed the runtime dir my previous version was using, then applied this patch, and it's all working nice. LSP, warnings and so on.

Reviewed-by: lucasew <lucasew@users.noreply.github.com>
