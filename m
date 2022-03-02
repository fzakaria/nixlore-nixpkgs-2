From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B+ does not boot with latest kernel from 21.11
Date: Wed, 02 Mar 2022 01:48:16 +0000
Message-ID: <162435.c1056050292@nixpkgs.nixlore.dev>
In-Reply-To: <162435@nixpkgs.nixlore.dev>
References: <162435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162435#issuecomment-1056050292
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the recommendations from https://github.com/NixOS/nixpkgs/issues/142848#issuecomment-1033465663, I downloaded a new u-boot build from https://hydra.nixos.org/build/166809101 and that successfully brought my system back up.

Would be great if there's a reminder to sync u-boot (or automatically update it).
