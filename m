From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: 7.3.0 -> 8.3.0
Date: Tue, 24 Oct 2023 11:10:07 +0000
Message-ID: <243918.c1777000433@nixpkgs.nixlore.dev>
In-Reply-To: <243918@nixpkgs.nixlore.dev>
References: <243918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243918#issuecomment-1777000433
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

harfbuzz 8.2.2 is out, which needs some extra build flags to make the cmake config generate correctly. Please include https://github.com/NixOS/nixpkgs/pull/247963 when merging this
