From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Fri, 21 Aug 2020 07:47:55 +0000
Message-ID: <95662.c678097829@nixpkgs.nixlore.dev>
In-Reply-To: <95662@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#issuecomment-678097829
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @saschagrunert Do you want to try fixing aarch64 build failure before we merge? If not I'm fine with just disabling the package on aarch64.

Hm yeah let's exclude it for now. I check if I can fix this in the upstream sources.
