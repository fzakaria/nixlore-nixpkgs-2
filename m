From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix inkscape extensions
Date: Wed, 04 Oct 2023 20:40:30 +0000
Message-ID: <258885.c1747607537@nixpkgs.nixlore.dev>
In-Reply-To: <258885@nixpkgs.nixlore.dev>
References: <258885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258885#issuecomment-1747607537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please check if filelock is still needed in 1.3? IIRC I did not see any references in the source code: https://github.com/NixOS/nixpkgs/pull/245431#discussion_r1313824049
