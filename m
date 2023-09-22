From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Fri, 22 Sep 2023 16:35:09 +0000
Message-ID: <242009.c1731717118@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1731717118
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the shell participate in my session startup? I thought the modern boot process finally got rid of shell and launches `systemd -> sddm -> startplasma-wayland` directly.
