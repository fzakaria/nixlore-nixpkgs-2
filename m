From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustBuildCrate: properly handle cargo env pragmas with spaces
Date: Thu, 03 Nov 2022 05:52:37 +0000
Message-ID: <199300.c1301676659@nixpkgs.nixlore.dev>
In-Reply-To: <199300@nixpkgs.nixlore.dev>
References: <199300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199300#issuecomment-1301676659
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, _now_ I think it's ready. I made a derp with escaping myself so it didn't work if multiple lines were present. I addressed the issue.
