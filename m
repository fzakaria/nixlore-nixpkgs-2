From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: 2021.07 -> 2022.01
Date: Tue, 29 Mar 2022 18:45:22 +0000
Message-ID: <166198.c1082248309@nixpkgs.nixlore.dev>
In-Reply-To: <166198@nixpkgs.nixlore.dev>
References: <166198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166198#issuecomment-1082248309
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the CI failure. Hydra is evidently cross about my change to postUnpack, but I don't understand why it's trying to create $HOME. Help?
