From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: exim-4.93.0.4: 1 advisory [7.8]
Date: Fri, 19 Jun 2020 13:41:40 +0000
Message-ID: <90774.c646642971@nixpkgs.nixlore.dev>
In-Reply-To: <90774@nixpkgs.nixlore.dev>
References: <90774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90774#issuecomment-646642971
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to only affect OpenSUSE and their default config. Since we're not one of those distros that ship a complicated default config with exim, we actually specify **4** lines of config in the module, I'm quite sure we're not affected by this.
