From: "seghers" <seghers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightburn: 1.2.01 -> 1.4.05
Date: Thu, 04 May 2023 18:20:26 +0000
Message-ID: <194779.c1535213802@nixpkgs.nixlore.dev>
In-Reply-To: <194779@nixpkgs.nixlore.dev>
References: <194779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194779#issuecomment-1535213802
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch added a `lightburn.sh` script which contains
`/usr/share/lightburn/AppRun`

Should we also make such changes or does `wrapQtApp` handle this?
