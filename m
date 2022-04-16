From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxStable: add patch for CVE-2021-3618
Date: Sat, 16 Apr 2022 18:15:54 +0000
Message-ID: <168941.c1100724656@nixpkgs.nixlore.dev>
In-Reply-To: <168941@nixpkgs.nixlore.dev>
References: <168941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168941#issuecomment-1100724656
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we even have anything in-tree that builds with `withMail = true`. Would be nice to have a basic nixos test for this functionality.
