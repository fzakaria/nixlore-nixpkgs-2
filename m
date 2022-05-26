From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: default to vala_0_56
Date: Thu, 26 May 2022 09:27:59 +0000
Message-ID: <172744.c1138341267@nixpkgs.nixlore.dev>
In-Reply-To: <172744@nixpkgs.nixlore.dev>
References: <172744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172744#issuecomment-1138341267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it is realistic to have this backported, we are in backport phase of ZHF now. We might even want to wait after the ZHF ends in order to not introduce fake build failures.
