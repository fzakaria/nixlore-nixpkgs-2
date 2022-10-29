From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sat, 29 Oct 2022 07:16:24 +0000
Message-ID: <121583.c1295757229@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-1295757229
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schuelermine I didn't even realize that `.vsix` files are now provided per-platform before your PR. Do you know how the platform-specific packages differ from the ones downloaded without specifying the platform? BTW, is there a way to download .vsix files platform-wise from VSCode Marketplace?
