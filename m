From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Sun, 04 Oct 2026 15:43:38 +0000
Message-ID: <230623.c5981725426@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-5981725426
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> worked for me aswell using that flake. Vulnerabilities not showing up tho, I'm checking it out.

Got it now - thanks! I put the [agent config on cachix](https://github.com/nealfennimore/wazuh-agent-nixos#use-the-binary-cache) if anyone wants to use the agent without having to build it.
