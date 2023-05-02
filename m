From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: Disable O_DIRECT to fix assert when writing to tmpfs
Date: Tue, 02 May 2023 19:53:33 +0000
Message-ID: <229313.c1532061772@nixpkgs.nixlore.dev>
In-Reply-To: <229313@nixpkgs.nixlore.dev>
References: <229313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229313#issuecomment-1532061772
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Final thing (sorry I didn't have much sleep those last days), can you reformat your commits (and the PR title) according to the CONTRIBUTING guide? `nixos/virtualisation/proxmox-image: disable O_DIRECT to fix assert errors` something along those lines with a proper comment message explaining the context.
