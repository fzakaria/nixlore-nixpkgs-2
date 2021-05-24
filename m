From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Mon, 24 May 2021 14:48:31 +0000
Message-ID: <124261.c847093319@nixpkgs.nixlore.dev>
In-Reply-To: <124261@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#issuecomment-847093319
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Thanks, force pushed

@Synthetica9 Can you point me in the right direction on where to set this in the test runner? I really have no idea where to look. **Edit**: Do I just add it to `build-vms.nix` into `buildVm`?

@NixOS/nixos-release-managers Do you think this should be backported to 21.05? (assuming I can get rid of the warnings in the tests)
