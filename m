From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: 1.6.4 -> 1.6.5
Date: Fri, 25 Jun 2021 13:28:41 +0000
Message-ID: <128072.c868500446@nixpkgs.nixlore.dev>
In-Reply-To: <128072@nixpkgs.nixlore.dev>
References: <128072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128072#issuecomment-868500446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128072` at 65196202 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.vadimcn.vscode-lldb

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:54:15:
```
   |
54 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 128072` at 65196202 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.vadimcn.vscode-lldb

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:54:15:
```
   |
54 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
```
