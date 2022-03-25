From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv fails to build on certain systems
Date: Fri, 25 Mar 2022 09:18:53 +0000
Message-ID: <107657.c1078814361@nixpkgs.nixlore.dev>
In-Reply-To: <107657@nixpkgs.nixlore.dev>
References: <107657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107657#issuecomment-1078814361
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found another assertion in the test repeatedly failing on Hydra, so I disabled it in 173de4efbf4a475175beb0ae9b93a760efcf264a
