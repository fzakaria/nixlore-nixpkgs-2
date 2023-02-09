From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Thu, 09 Feb 2023 00:15:53 +0000
Message-ID: <212165.c1423408248@nixpkgs.nixlore.dev>
In-Reply-To: <212165@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#issuecomment-1423408248
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing due to `error: format not a string literal and no format arguments [-Werror=format-security]`, may have to disable some hardening.
