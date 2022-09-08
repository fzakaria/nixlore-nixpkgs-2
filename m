From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Thu, 08 Sep 2022 19:11:57 +0000
Message-ID: <187359.c1241121515@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1241121515
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER I applied your suggestions, though instead of `-I nixpkgs=../../..` I used `-I nixpkgs=./.` for all packages as explained in https://github.com/NixOS/nixpkgs/pull/187359#discussion_r965607996.
