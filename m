From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.open segfaults
Date: Mon, 20 Feb 2023 10:43:45 +0000
Message-ID: <190111.c1436729402@nixpkgs.nixlore.dev>
In-Reply-To: <190111@nixpkgs.nixlore.dev>
References: <190111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190111#issuecomment-1436729402
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GoldsteinE This is an upstream issue, for more details please consult this comment and GitHub issue: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/421#issuecomment-1400824463

The open source nvidia driver gets updated quite quickly on unstable, so as soon as nvidia releases a fix, it is often available from the binary cache within less then a week.
