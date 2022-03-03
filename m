From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_deriving: fix build with ocaml 4.07
Date: Thu, 03 Mar 2022 19:52:22 +0000
Message-ID: <162421.c1058426397@nixpkgs.nixlore.dev>
In-Reply-To: <162421@nixpkgs.nixlore.dev>
References: <162421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162421#issuecomment-1058426397
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. `ounit` is a compatibility layer (around `ounit2`) for legacy code not yet updated to `ounit2`.
