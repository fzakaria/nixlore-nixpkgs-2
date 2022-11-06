From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Sun, 06 Nov 2022 09:50:08 +0000
Message-ID: <199830.c1304760762@nixpkgs.nixlore.dev>
In-Reply-To: <199830@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#issuecomment-1304760762
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should rush (parts of) this into 21.11 or not.  [We're already](https://github.com/NixOS/nixpkgs/issues/193585) in the phase where "breaking changes" affecting many packages shouldn't be done (except desktop environments).  EDIT: the systemd changes will be in 21.11.
