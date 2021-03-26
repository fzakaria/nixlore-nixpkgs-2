From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable SRv6 options
Date: Fri, 26 Mar 2021 17:55:20 +0000
Message-ID: <117645.c808411502@nixpkgs.nixlore.dev>
In-Reply-To: <117645@nixpkgs.nixlore.dev>
References: <117645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117645#issuecomment-808411502
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, `IPV6_SEG6_BPF` is available in 4.18+ kernels. PR updated to correct the version constraint.
