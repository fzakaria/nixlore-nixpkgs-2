From: "orowith2os" <orowith2os@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inochi2D: do not publish in-repo with branding
Date: Tue, 20 Dec 2022 18:08:46 +0000
Message-ID: <170315.c1359934174@nixpkgs.nixlore.dev>
In-Reply-To: <170315@nixpkgs.nixlore.dev>
References: <170315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170315#issuecomment-1359934174
X-GitHub-Login: orowith2os
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luxus no, I looked into it but decided against it, as building offline (reproducibly) is *very* hard and I want to prioritize the flatpak package, as that can have the same end result but with better security (sandboxing), and more people use Flatpak than Nix.
