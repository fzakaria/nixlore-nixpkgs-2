From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bison: 3.7.6 -> 3.8.2
Date: Wed, 20 Oct 2021 18:39:34 +0000
Message-ID: <141210.c947936513@nixpkgs.nixlore.dev>
In-Reply-To: <141210@nixpkgs.nixlore.dev>
References: <141210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141210#issuecomment-947936513
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I think I saw flake once as well.

I decoupled `bison` and `bison_3_5` definitions to simplify changes against newer version and to make it more explicit there is more than one `bison` in `nixpkgs`,
