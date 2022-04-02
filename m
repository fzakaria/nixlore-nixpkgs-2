From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch and Kibana 7 still on 7.11
Date: Sat, 02 Apr 2022 17:27:29 +0000
Message-ID: <166840.c1086684371@nixpkgs.nixlore.dev>
In-Reply-To: <166840@nixpkgs.nixlore.dev>
References: <166840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166840#issuecomment-1086684371
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you upgraded your nixos channel recently? Try `sudo nix-channel ---upgrade`, then `nixos-rebuild switch`.
