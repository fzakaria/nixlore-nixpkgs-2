From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.05] qt6: 6.5.1 -> 6.5.2
Date: Wed, 23 Aug 2023 01:53:51 +0000
Message-ID: <246756.c1689144874@nixpkgs.nixlore.dev>
In-Reply-To: <246756@nixpkgs.nixlore.dev>
References: <246756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246756#issuecomment-1689144874
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @rnhmjoj , I failed to build `qtgrpc 6.5.2`, do you have any suggestions?

This could be due to the protobuf update in https://github.com/NixOS/nixpkgs/pull/244539
