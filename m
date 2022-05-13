From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.92.0
Date: Fri, 13 May 2022 22:19:06 +0000
Message-ID: <172808.c1126549087@nixpkgs.nixlore.dev>
In-Reply-To: <172808@nixpkgs.nixlore.dev>
References: <172808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172808#issuecomment-1126549087
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reliance on static binaries for a specific architecture for a specific operating system is not ideal, but we can rewrite the derivation to package the OCaml bits later.
