From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.9.6 -> 0.10.0
Date: Tue, 13 Oct 2020 22:19:11 +0000
Message-ID: <100452.c708040315@nixpkgs.nixlore.dev>
In-Reply-To: <100452@nixpkgs.nixlore.dev>
References: <100452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100452#issuecomment-708040315
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`goPackagePath` can be removed, it isn't needed with `buildGoModule`
