From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only disable aligned_alloc for darwin build/host/target platforms
Date: Mon, 01 May 2023 23:51:09 +0000
Message-ID: <226290.c1530598839@nixpkgs.nixlore.dev>
In-Reply-To: <226290@nixpkgs.nixlore.dev>
References: <226290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226290#issuecomment-1530598839
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasnaur Since this only affects cross, do you think you could massage this into a zero rebuild change?
