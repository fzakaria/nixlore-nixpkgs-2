From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilter-ladspa,nixos/deepfilter,nixos/rnnoise: init
Date: Tue, 11 Jul 2023 21:11:31 +0000
Message-ID: <240048.c1631514963@nixpkgs.nixlore.dev>
In-Reply-To: <240048@nixpkgs.nixlore.dev>
References: <240048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240048#issuecomment-1631514963
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails since the hash of what fetchFromGitHub downloads does not match the one defined in the derivation. Was there a rebase or something?
