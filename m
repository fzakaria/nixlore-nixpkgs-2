From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Tue, 11 Apr 2023 13:33:32 +0000
Message-ID: <213632.c1503362146@nixpkgs.nixlore.dev>
In-Reply-To: <213632@nixpkgs.nixlore.dev>
References: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632#issuecomment-1503362146
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, we changed mechanism for TeX Live dependencies in #218331 (the attribute `passthru.tlDeps`) and wrote new documentation. @phdcybersec could you please confirm if the new system works for you? If so, we should close the issue!
