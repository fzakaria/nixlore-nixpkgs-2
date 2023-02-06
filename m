From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] dvc: 2.17.0 -> 2.43.1
Date: Mon, 06 Feb 2023 01:25:21 +0000
Message-ID: <213038.c1418357950@nixpkgs.nixlore.dev>
In-Reply-To: <213038@nixpkgs.nixlore.dev>
References: <213038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213038#issuecomment-1418357950
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 213038` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- dvc
- dvc-with-remotes
- python310Packages.dvc-gs
- python310Packages.dvc-s3
- python310Packages.dvc-task
- python310Packages.gcsfs
- python311Packages.dvc-gs
- python311Packages.gcsfs

  15 packages built:

- python310Packages.dvc-azure
- python310Packages.dvc-http
- python310Packages.dvc-ssh
- python310Packages.dvc-studio-client
- python310Packages.dvclive
- python310Packages.iterative-telemetry
- python310Packages.sshfs
- python311Packages.dvc-azure
- python311Packages.dvc-http
- python311Packages.dvc-s3
- python311Packages.dvc-ssh
- python311Packages.dvc-studio-client
- python311Packages.dvclive
- python311Packages.iterative-telemetry
- python311Packages.sshfs
