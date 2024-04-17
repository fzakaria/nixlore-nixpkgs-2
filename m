From: "sjdwhiting" <sjdwhiting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 19:48:50 +0000
Message-ID: <230623.c2062097000@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2062097000
X-GitHub-Login: sjdwhiting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@V3ntus Good to know, thankfully it does look like it might be here soon. 

Are you doing anything beyond `services.wazuh.agent.enable = true;` to get it running? I'm getting a series of errors about missing attributes going that route. I've sourced your branch in my system's flake.nix for my nixpkgs.
