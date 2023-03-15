From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: 2023.2.2804 -> 2023.3.1505
Date: Wed, 15 Mar 2023 23:15:03 +0000
Message-ID: <221293.c1470965736@nixpkgs.nixlore.dev>
In-Reply-To: <221293@nixpkgs.nixlore.dev>
References: <221293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221293#issuecomment-1470965736
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the reason we keep having the extension "expire" is our updates unintentionally use pre-release versions: https://github.com/gitkraken/vscode-gitlens/issues/2531
