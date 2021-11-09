From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proj.x86_64-darwin build failing
Date: Tue, 09 Nov 2021 15:47:37 +0000
Message-ID: <142875.c964277267@nixpkgs.nixlore.dev>
In-Reply-To: <142875@nixpkgs.nixlore.dev>
References: <142875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142875#issuecomment-964277267
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `getrlimit(RLIMIT_NOFILE)`?
