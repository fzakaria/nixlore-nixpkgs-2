From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: cleaned up iconv dependencies of inputs to synthpop
Date: Mon, 06 Feb 2023 02:59:07 +0000
Message-ID: <212539.c1418431622@nixpkgs.nixlore.dev>
In-Reply-To: <212539@nixpkgs.nixlore.dev>
References: <212539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212539#issuecomment-1418431622
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added libiconv to the general builder for darwin systems: https://github.com/NixOS/nixpkgs/pull/214866. Let me know if it should go elsewhere. If it works, this PR can be closed.
