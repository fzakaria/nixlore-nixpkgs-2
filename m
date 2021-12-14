From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: allow overriding CREATE_ADMIN
Date: Tue, 14 Dec 2021 11:44:01 +0000
Message-ID: <150546.c993458486@nixpkgs.nixlore.dev>
In-Reply-To: <150546@nixpkgs.nixlore.dev>
References: <150546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150546#issuecomment-993458486
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use this software so have no opinion on this PR but what's wrong with using `lib.mkForce` in your configuration?
