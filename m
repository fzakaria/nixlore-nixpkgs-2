From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: use latest jdk
Date: Mon, 01 Feb 2021 14:42:02 +0000
Message-ID: <111537.c770906777@nixpkgs.nixlore.dev>
In-Reply-To: <111537@nixpkgs.nixlore.dev>
References: <111537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111537#issuecomment-770906777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 111537` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- pig
- python37Packages.skein
- python38Packages.skein
- python39Packages.skein
- spark

  5 packages failed to build:

- hadoop_3_0
- hadoop_3_1
- javaPackages.junit_4_12
- javaPackages.mavenHello_1_0
- javaPackages.mavenHello_1_1

  7 packages built:

- exhibitor
- gephi
- global-platform-pro
- maven (maven3)
- plantuml-server
- soapui
- sourcetrail
