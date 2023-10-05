From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeFileSync: No GSettings schemas are installed on the system
Date: Thu, 05 Oct 2023 07:38:05 +0000
Message-ID: <222755.c1748280318@nixpkgs.nixlore.dev>
In-Reply-To: <222755@nixpkgs.nixlore.dev>
References: <222755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222755#issuecomment-1748280318
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does adding `wrapGAppsHook` to `nativeBuildInputs` work for you?

How does one add this in their configuration.nix file? Do we just add pkgs.wrapGAppsHook into our environment.systempackages?
