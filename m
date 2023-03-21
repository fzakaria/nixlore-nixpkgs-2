From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Tue, 21 Mar 2023 14:42:05 +0000
Message-ID: <222323.c1477964406@nixpkgs.nixlore.dev>
In-Reply-To: <222323@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#issuecomment-1477964406
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, zoom gets rebuilt by this. We might want to look into what bloats the reverse closure.
