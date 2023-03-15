From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] dvc: 2.17.0 -> 2.43.1
Date: Wed, 15 Mar 2023 12:58:59 +0000
Message-ID: <213038.c1469963439@nixpkgs.nixlore.dev>
In-Reply-To: <213038@nixpkgs.nixlore.dev>
References: <213038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213038#issuecomment-1469963439
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 213038` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- dvc-with-remotes
- python310Packages.dvc-gs
- python310Packages.gcsfs
- python311Packages.dvc-gs
- python311Packages.dvc-studio-client
- python311Packages.gcsfs
- python311Packages.scmrepo

  22 packages built:

- dvc
- python310Packages.dvc-azure
- python310Packages.dvc-data
- python310Packages.dvc-http
- python310Packages.dvc-objects
- python310Packages.dvc-s3
- python310Packages.dvc-ssh
- python310Packages.dvc-studio-client
- python310Packages.dvc-task
- python310Packages.dvclive
- python310Packages.iterative-telemetry
- python310Packages.scmrepo
- python310Packages.sqltrie
- python311Packages.dvc-azure
- python311Packages.dvc-data
- python311Packages.dvc-http
- python311Packages.dvc-objects
- python311Packages.dvc-s3
- python311Packages.dvc-ssh
- python311Packages.dvclive
- python311Packages.iterative-telemetry
- python311Packages.sqltrie
