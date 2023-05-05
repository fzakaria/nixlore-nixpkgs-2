From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bootspec: Fix cross for nixos-system systemBuilder
Date: Fri, 05 May 2023 14:18:18 +0000
Message-ID: <230027.c1536332604@nixpkgs.nixlore.dev>
In-Reply-To: <230027@nixpkgs.nixlore.dev>
References: <230027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230027#issuecomment-1536332604
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we would need to make the `writeCueValidator` cross-friendly.
