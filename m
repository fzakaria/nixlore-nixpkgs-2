From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rebuild issues, grub
Date: Tue, 09 Nov 2021 22:02:39 +0000
Message-ID: <145249.c964586832@nixpkgs.nixlore.dev>
In-Reply-To: <145249@nixpkgs.nixlore.dev>
References: <145249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145249#issuecomment-964586832
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc this can happen because of mismatched kernel and kernel header versions 
`failed to validate module [nf_tables] BTF: -22`

they aren't grub errors btw
