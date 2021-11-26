From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't launch sway in a vmware virtual machine.
Date: Fri, 26 Nov 2021 10:26:00 +0000
Message-ID: <147392.c979859323@nixpkgs.nixlore.dev>
In-Reply-To: <147392@nixpkgs.nixlore.dev>
References: <147392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147392#issuecomment-979859323
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not related to NixOS: https://github.com/swaywm/sway/issues/5834
A workaround though is setting `WLR_NO_HARDWARE_CURSORS=1`.
