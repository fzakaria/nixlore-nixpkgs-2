From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: 1.2.1 -> 1.4.1 [WIP]
Date: Mon, 26 Apr 2021 16:43:51 +0000
Message-ID: <120757.c826988373@nixpkgs.nixlore.dev>
In-Reply-To: <120757@nixpkgs.nixlore.dev>
References: <120757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120757#issuecomment-826988373
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it turns out that the new version uses OR-tools, which seems to be unavailable for Java in NixOS. I guess we need to package OR-tools first...
