From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.elementpath: 2.5.3 -> 3.0.0
Date: Sun, 17 Jul 2022 22:52:06 +0000
Message-ID: <181859.c1186622220@nixpkgs.nixlore.dev>
In-Reply-To: <181859@nixpkgs.nixlore.dev>
References: <181859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181859#issuecomment-1186622220
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/ys9vhmcykrilkss1xanl2laxn3caz6dy-python3.9-xmlschema-1.11.3.drv' failed with exit code 1; last 10 log lines:
  adding 'xmlschema-1.11.3.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./xmlschema-1.11.3-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement elementpath<3.0.0,>=2.5.0 (from xmlschema) (from versions: none)
  ERROR: No matching distribution found for elementpath<3.0.0,>=2.5.0
```
