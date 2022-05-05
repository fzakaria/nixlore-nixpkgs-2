From: "hlopezvg" <hlopezvg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.1.1 -> 6.2.0
Date: Thu, 05 May 2022 07:07:34 +0000
Message-ID: <170923.c1118238405@nixpkgs.nixlore.dev>
In-Reply-To: <170923@nixpkgs.nixlore.dev>
References: <170923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170923#issuecomment-1118238405
X-GitHub-Login: hlopezvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> QEMU 6.2.0 is a major release, with [breaking changes](https://qemu-project.gitlab.io/qemu/about/removed-features.html). It therefore does not meet the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes), so we can't upgrade it on NixOS 21.11. If there's a specific patch you want backported, we might be able to do that. Alternatively, in Nixpkgs unstable we have the latest version of QEMU, 7.0.0.

@alyssais thanks for your comments. I think we will use a different approach to our specific case.
