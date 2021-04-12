From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.55.0 -> 1.55.1
Date: Mon, 12 Apr 2021 20:07:40 +0000
Message-ID: <119024.r633922239@nixpkgs.nixlore.dev>
In-Reply-To: <119024@nixpkgs.nixlore.dev>
References: <119024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119024#pullrequestreview-633922239
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86-64-linux:

```
2 packages built:
vscode vscode-with-extensions

[nix-shell:~/.cache/nixpkgs-review/pr-119024]$ code --help
Visual Studio Code 1.55.1

Usage: code [options][paths...]
...
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
