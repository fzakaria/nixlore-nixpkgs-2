From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam_mount: fix cryptmount options
Date: Fri, 19 May 2023 19:26:10 +0000
Message-ID: <232873.c1555132140@nixpkgs.nixlore.dev>
In-Reply-To: <232873@nixpkgs.nixlore.dev>
References: <232873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232873#issuecomment-1555132140
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it in a VM and @jzbor was right with the assumption that the options were not passed. For me it works now, but of course it would be nice if @jzbor can confirm it too.
