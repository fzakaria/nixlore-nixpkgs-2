From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 10 Jan 2024 19:39:50 +0000
Message-ID: <243169.c1885587077@nixpkgs.nixlore.dev>
In-Reply-To: <243169@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#issuecomment-1885587077
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test kerberos.mit kerberos.heimdal nixosTests.krb5.example-config pam-file-contents nfs4.kerberos
