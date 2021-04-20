From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: 1.6.1 -> 1.6.4
Date: Tue, 20 Apr 2021 16:22:35 +0000
Message-ID: <119945.c823416299@nixpkgs.nixlore.dev>
In-Reply-To: <119945@nixpkgs.nixlore.dev>
References: <119945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119945#issuecomment-823416299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove jq from inputs and use postFixup like the bot discovered.
