From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: replace docker shim with CRI-O
Date: Thu, 24 Sep 2020 08:24:59 +0000
Message-ID: <96084.c698196623@nixpkgs.nixlore.dev>
In-Reply-To: <96084@nixpkgs.nixlore.dev>
References: <96084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96084#issuecomment-698196623
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready for testing and review. PTAL @NixOS/podman @johanot @srhb 

@GrahamcOfBorg test kubernetes.dns
@GrahamcOfBorg test kubernetes.rbac
