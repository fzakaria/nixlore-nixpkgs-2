From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops fails to build.
Date: Fri, 05 Aug 2022 12:39:59 +0000
Message-ID: <147034.c1206399983@nixpkgs.nixlore.dev>
In-Reply-To: <147034@nixpkgs.nixlore.dev>
References: <147034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147034#issuecomment-1206399983
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Is there a current way to get oneself an overview of what's working in NixOps 2 master, and what isn't?

Is it https://github.com/NixOS/nixops/projects/4?

I would like to contribute testing it, but need to know:

* what the migration path from nixops 1 is (can I continue to use my existing state files?)
* whether there are dangerous unaddressed issues (will it wipe my infrastructure?)
* if there are key unsupported parts that nixops 1 has (Hetzner support, EC2 support, Route53 support)
