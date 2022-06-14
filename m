From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Tue, 14 Jun 2022 07:25:28 +0000
Message-ID: <177601.c1154815639@nixpkgs.nixlore.dev>
In-Reply-To: <177601@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#issuecomment-1154815639
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test nfs3.simple nfs4.kerberos nfs4.simple

The `nfs3.simple` test is already broken on `unstable`.
