From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Sun, 19 Sep 2021 15:33:09 +0000
Message-ID: <132319.c922492591@nixpkgs.nixlore.dev>
In-Reply-To: <132319@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#issuecomment-922492591
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny awesome stuff. What are the plans from here? Once the ui is in place what happens if a sysadmin has set rules with the NixOS firewall declaratively? If a user modifies these NixOS rules with `opensnitch` the rules will come back as soon as the firewall is reloaded.

Thoughts?
