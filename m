From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] openssh/openssh_hpn: Fix CVE-2023-25136
Date: Tue, 14 Feb 2023 10:43:00 +0000
Message-ID: <216176.c1429509202@nixpkgs.nixlore.dev>
In-Reply-To: <216176@nixpkgs.nixlore.dev>
References: <216176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216176#issuecomment-1429509202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofBorg build openssh openssh_hpn openssh.passthru.tests
@ofBorg test openssh
