From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Sat, 04 Mar 2023 14:36:13 +0000
Message-ID: <161431.c1454759851@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1454759851
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mt-caret How are you accessing `nvidia-smi`? Was your snippet enough to expose `nvidia-smi` into the container? Or are you installing the nix package in the container?
