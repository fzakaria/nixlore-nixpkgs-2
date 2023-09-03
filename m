From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: remove custom lldb
Date: Sun, 03 Sep 2023 16:51:35 +0000
Message-ID: <246652.c1704351535@nixpkgs.nixlore.dev>
In-Reply-To: <246652@nixpkgs.nixlore.dev>
References: <246652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246652#issuecomment-1704351535
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 246652` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:

Actually the failure happens prior to this PR, too. I'd love to get rid of the custom lldb. It's not friendly to maintainers, IMO
