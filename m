From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: init at 3.2.2
Date: Thu, 04 Aug 2022 01:17:03 +0000
Message-ID: <184675.c1204650707@nixpkgs.nixlore.dev>
In-Reply-To: <184675@nixpkgs.nixlore.dev>
References: <184675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184675#issuecomment-1204650707
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed that this will not work since both variables are fixed output derivations

There are works on making these fetchers overriable: https://github.com/NixOS/nixpkgs/pull/158018
