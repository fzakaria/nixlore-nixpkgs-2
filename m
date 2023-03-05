From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-3: 3.35 -> 3.37
Date: Sun, 05 Mar 2023 04:47:29 +0000
Message-ID: <206087.c1454989343@nixpkgs.nixlore.dev>
In-Reply-To: <206087@nixpkgs.nixlore.dev>
References: <206087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206087#issuecomment-1454989343
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to build the actualy ns3 binary, but just seems to build
```

ls /nix/store/...-ns-3-35/bin]

ns3.35-bench-packets-debug    ns3.35-print-introspected-doxygen-debug  ns3.35-tap-creator-debug
ns3.35-bench-simulator-debug  ns3.35-raw-sock-creator-debug            ns3.35-tap-device-creator-debug
```
