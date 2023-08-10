From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinocchio: 2.6.19 -> 2.6.20
Date: Thu, 10 Aug 2023 10:10:31 +0000
Message-ID: <248118.c1672939337@nixpkgs.nixlore.dev>
In-Reply-To: <248118@nixpkgs.nixlore.dev>
References: <248118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248118#issuecomment-1672939337
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248118` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- crocoddyl
- python310Packages.crocoddyl
- python310Packages.example-robot-data
- python311Packages.crocoddyl
- python311Packages.example-robot-data

  4 packages built:

- example-robot-data
- pinocchio
- python310Packages.pinocchio
- python311Packages.pinocchio
