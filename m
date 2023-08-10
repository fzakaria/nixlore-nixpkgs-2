From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: fix build by restoring p11-kit module installation path
Date: Thu, 10 Aug 2023 05:04:46 +0000
Message-ID: <248103.c1672559217@nixpkgs.nixlore.dev>
In-Reply-To: <248103@nixpkgs.nixlore.dev>
References: <248103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248103#issuecomment-1672559217
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since #244633, the installation path for p11-kit was picked up to be in the p11-kit out path, which obviously doesn't work. 

May you explain this further to see it we can fix this in p11-kit itself.
