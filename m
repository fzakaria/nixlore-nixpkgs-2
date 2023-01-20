From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mtxclient, nheko fail to build on aarch64-linux
Date: Fri, 20 Jan 2023 13:00:22 +0000
Message-ID: <211758.c1398344691@nixpkgs.nixlore.dev>
In-Reply-To: <211758@nixpkgs.nixlore.dev>
References: <211758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211758#issuecomment-1398344691
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forcing it to use gcc11Stdenv may fix the issue.
