From: "paroxp" <paroxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/sonarr: add package option
Date: Wed, 26 Oct 2022 09:38:05 +0000
Message-ID: <197872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197872
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

At the moment when Sonarr service is enabled on the system, we get the default package available for that system version. This commit introduces an option to override the package, giving the ability to pinpoint to a specific version of the software.

###### Things done

Didn't get to testing. Based of a different package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197872
base-commit: b4c2ae10f9aeeae09aa56c35402529ec2b8f7c99
