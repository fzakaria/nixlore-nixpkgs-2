From: "michaelld" <michaelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Thu, 17 Feb 2022 21:15:29 +0000
Message-ID: <160152.c1043455371@nixpkgs.nixlore.dev>
In-Reply-To: <160152@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1043455371
X-GitHub-Login: michaelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hexagonal-sun well drat ... I haven't had time to look at cpu_features since they closed the "support for M1" PR ... guess I need to get there sooner rather than later, as I need to update the Volk port in MacPorts & this will require either an external cpu_features or patching the submodule version
