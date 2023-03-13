From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Mon, 13 Mar 2023 17:01:26 +0000
Message-ID: <161369.c1466535942@nixpkgs.nixlore.dev>
In-Reply-To: <161369@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#issuecomment-1466535942
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.  Mild refactor and prepare for the upcoming hash-query feature of OpenVSX. See https://github.com/eclipse/openvsx/pull/678.
2.  Bump to the top of the master branch.
3.  Suppress the false-positive ShellCheck information (SC2028). See https://github.com/koalaman/shellcheck/issues/2486.
