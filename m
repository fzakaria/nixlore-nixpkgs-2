From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 08:55:45 +0000
Message-ID: <193216.rc1040672628@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040085985@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040085985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040672628
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.xml b/nixos/modules/services/blockchain/nimbus/beacon-node.xml
> @@ -0,0 +1,61 @@
> +<chapter xmlns="http://docbook.org/ns/docbook"

Can you explain more about what that means? Any wiki page you can link to about docbook usage in `nixpkgs`?
