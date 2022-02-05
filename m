From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydevccu: 0.1.1 -> 0.1.2
Date: Sat, 05 Feb 2022 02:08:26 +0000
Message-ID: <157237.r873748524@nixpkgs.nixlore.dev>
In-Reply-To: <157237@nixpkgs.nixlore.dev>
References: <157237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157237#pullrequestreview-873748524
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in only downstream:

```
https://github.com/NixOS/nixpkgs/pull/157237

2 packages failed to build:
python310Packages.hahomematic python39Packages.hahomematic

2 packages built:
python310Packages.pydevccu python39Packages.pydevccu
```
