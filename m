From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Improve platform checkboxes
Date: Sat, 14 Aug 2021 13:53:54 +0000
Message-ID: <133995.c898897477@nixpkgs.nixlore.dev>
In-Reply-To: <133995@nixpkgs.nixlore.dev>
References: <133995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133995#issuecomment-898897477
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the darwin case.  If you think that sandboxing is sufficiently relevant there, we could split the `macOS` checkbox into multiple ones.  (We have two quite different macOS platforms as well; that's probably even more relevant than sandboxing.)
