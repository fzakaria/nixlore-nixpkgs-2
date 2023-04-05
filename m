From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 05 Apr 2023 23:05:49 +0000
Message-ID: <222254.c1498264878@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1498264878
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So you think that the pygobject3 will fix this? Still waiting on my virtual machine to install.
> 
> @jtojnar knows _way_ more about it than I do, so I would defer to what they say. I only mentioned that because adding it locally seemed to be enough to get everything to work (I didn't entirely clear my environment either, just `PATH`, so the whole `wrapGAppsNoGuiHook` might be needed)

Makes sense. I'll try building it in the VM and see if it's functional - I want to get this right so that it works as expected on a new NixOS install.  I am hopeful I'll get it in before 23.05 is released, but there's plenty of time for that :) Thank you both for your assistance.
