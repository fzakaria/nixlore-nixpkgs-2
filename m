From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Mon, 26 Jun 2023 14:46:08 +0000
Message-ID: <198269.c1607642879@nixpkgs.nixlore.dev>
In-Reply-To: <198269@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#issuecomment-1607642879
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still a small thing left todo which is: 
![image](https://github.com/NixOS/nixpkgs/assets/80165193/6608ed29-b64c-43ff-a85b-31478995c06a)
squashing the two commits that are not the maintainer one or renaming the one that removes the platform limit to something like `protoc-gen-twirp_typescript: remove platform limit` either is fine with, after that (and once ci ran successfully) I will merge this.
