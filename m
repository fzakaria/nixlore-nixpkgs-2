From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: use full path of output in the scripts
Date: Wed, 19 Apr 2023 11:59:32 +0000
Message-ID: <226847.c1514605605@nixpkgs.nixlore.dev>
In-Reply-To: <226847@nixpkgs.nixlore.dev>
References: <226847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226847#issuecomment-1514605605
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some build environments where we use Docker and the user's shell, where the shell profile is used, and `/nix` is available. So all use Docker, and the user shell keeps working.
