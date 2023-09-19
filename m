From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: run newuidmap/newgidmap from PATH
Date: Tue, 19 Sep 2023 00:13:03 +0000
Message-ID: <255988.c1724648857@nixpkgs.nixlore.dev>
In-Reply-To: <255988@nixpkgs.nixlore.dev>
References: <255988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255988#issuecomment-1724648857
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it call newuidmap/newgidmap from PATH? That way it works on both NixOS and non-NixOS.
