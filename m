From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_deriving: fix build with ocaml 4.07
Date: Thu, 03 Mar 2022 15:25:39 +0000
Message-ID: <162421.c1058154331@nixpkgs.nixlore.dev>
In-Reply-To: <162421@nixpkgs.nixlore.dev>
References: <162421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162421#issuecomment-1058154331
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it there doesn't seem to be a difference between `ounit` and `ounit2` since the first just installs 2 in its place
