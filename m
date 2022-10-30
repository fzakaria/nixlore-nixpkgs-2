From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Sun, 30 Oct 2022 09:13:47 +0000
Message-ID: <187791.c1296180516@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1296180516
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova I copied what you used in your config, but I'm getting an error when it builds about not being able to find `glslangValidator` - Which so far as I can tell, should exist (base package has it) and I even tried explicitly adding it *again* in my .nix file, but I'm having no luck. Did you do something I've missed?

https://gitea.krutonium.ca/Krutonium/My_Unified_NixOS_Config/src/commit/248734090c052297a35cdbab4d5416b8c78d7185/desktops/gnome.nix#L4-L21
