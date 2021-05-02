From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal doesn't reliably refresh
Date: Sun, 02 May 2021 10:27:53 +0000
Message-ID: <120050.c830786352@nixpkgs.nixlore.dev>
In-Reply-To: <120050@nixpkgs.nixlore.dev>
References: <120050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120050#issuecomment-830786352
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue when switching to unstable. It seems to be happening with both Sakura and GNOME Terminal, but only through NVidia PRIME. (I have a desktop with a GTX 550) I dont encounter the issue when running on the Intel GPU, or taking the output directly from the external GPU.

[my computer's configuration](https://github.com/lourkeur/config/blob/main/hosts/hadron.nix)
