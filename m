From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: include dev output as header path hint
Date: Thu, 20 Jul 2023 19:51:39 +0000
Message-ID: <182918.c1644511604@nixpkgs.nixlore.dev>
In-Reply-To: <182918@nixpkgs.nixlore.dev>
References: <182918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182918#issuecomment-1644511604
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong indentation in the cmake file, but indentation in those are just visual AFAIK
```
94-        "C:/AWSSDK/${AWSSDK_INSTALL_INCLUDEDIR}/aws/core"
95:    "/nix/store/ha5w42s778vvmr7liq5z4azjmwlx5c1h-aws-sdk-cpp-1.11.37-dev/include/aws/core"
```
