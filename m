From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.rdflib: add pip test dependency
Date: Fri, 11 Aug 2023 04:55:48 +0000
Message-ID: <246909.c1674211488@nixpkgs.nixlore.dev>
In-Reply-To: <246909@nixpkgs.nixlore.dev>
References: <246909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246909#issuecomment-1674211488
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 246909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- cwltool
- cwltool.dist
- python310Packages.cwl-upgrader
- python310Packages.cwl-upgrader.dist
- python310Packages.cwl-utils
- python310Packages.cwl-utils.dist
- python310Packages.schema-salad
- python310Packages.schema-salad.dist

  60 packages built:

- carla
- checkov
- checkov.dist
- ingen
- lmms
- pantheon-tweaks
- pantheon.elementary-files
- pantheon.elementary-files.dev
- pantheon.elementary-greeter
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pylode
- pylode.dist
- python310Packages.extruct
- python310Packages.extruct.dist
- python310Packages.heudiconv
- python310Packages.heudiconv.dist
- python310Packages.nipype
- python310Packages.nipype.dist
- python310Packages.prov
- python310Packages.prov.dist
- python310Packages.pyrdfa3
- python310Packages.pyrdfa3.dist
- python310Packages.rdflib
- python310Packages.rdflib.dist
- python310Packages.recipe-scrapers
- python310Packages.recipe-scrapers.dist
- python310Packages.scancode-toolkit
- python310Packages.scancode-toolkit.dist
- python310Packages.spdx-tools
- python310Packages.spdx-tools.dist
- zeitgeist.py (python310Packages.zeitgeist)
- python311Packages.extruct
- python311Packages.extruct.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python311Packages.nipype
- python311Packages.nipype.dist
- python311Packages.prov
- python311Packages.prov.dist
- python311Packages.pyrdfa3
- python311Packages.pyrdfa3.dist
- python311Packages.rdflib
- python311Packages.rdflib.dist
- python311Packages.recipe-scrapers
- python311Packages.recipe-scrapers.dist
- python311Packages.scancode-toolkit
- python311Packages.scancode-toolkit.dist
- python311Packages.spdx-tools
- python311Packages.spdx-tools.dist
- python311Packages.zeitgeist (python311Packages.zeitgeist.dev ,python311Packages.zeitgeist.lib ,python311Packages.zeitgeist.man ,python311Packages.zeitgeist.py)
- synapse
- tandoor-recipes
- zeitgeist
- zeitgeist.dev
- zeitgeist.lib
- zeitgeist.man
- zrythm
