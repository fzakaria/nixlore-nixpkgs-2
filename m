From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt VMs being stopped on system upgrade?
Date: Wed, 19 Apr 2023 19:11:26 +0000
Message-ID: <168821.c1515239070@nixpkgs.nixlore.dev>
In-Reply-To: <168821@nixpkgs.nixlore.dev>
References: <168821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168821#issuecomment-1515239070
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe some service has a missing `restartIfChanged`
