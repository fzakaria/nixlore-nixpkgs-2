From: "SayantanRC" <SayantanRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Fri, 06 Oct 2023 14:46:34 +0000
Message-ID: <259147.c1750806815@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1750806815
X-GitHub-Login: SayantanRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Craftzman7 it's better to remove it because it won't work anyway unless the postman team chooses to reverse their decision. Moreover, anyone who sees that postman is available in nixpkgs through search.nixos.org, might add it to the config file and break the build process.
