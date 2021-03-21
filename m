From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`mermaid-cli`_deprecated=E2=80=94replace_`mermaid-cli`_with?= =?utf-8?q?_`mermaid`?=
Date: Sun, 21 Mar 2021 17:50:25 +0000
Message-ID: <116951.c803631322@nixpkgs.nixlore.dev>
In-Reply-To: <116951@nixpkgs.nixlore.dev>
References: <116951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116951#issuecomment-803631322
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we don't package `mermaid-cli`, we use [`@mermaid-js/mermaid-cli`](https://github.com/mermaid-js/mermaid-cli) which is still maintained
https://github.com/NixOS/nixpkgs/blob/e6ca7b6e5b222cbbd0c91289a78c1f59a47f946d/pkgs/development/node-packages/node-packages.json#L152
