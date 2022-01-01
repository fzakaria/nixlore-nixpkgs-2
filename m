From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.9.5 -> 6.9.6
Date: Sat, 01 Jan 2022 08:52:20 +0000
Message-ID: <152880.r842326204@nixpkgs.nixlore.dev>
In-Reply-To: <152880@nixpkgs.nixlore.dev>
References: <152880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152880#pullrequestreview-842326204
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No longer launches.

```
HOSTNAME IS inspiron
Starting FrostWire...
Loading FrostWire:
/nix/store/zhyaphyzbp3pz7zpaqn5zgvj7l0vhcna-frostwire-6.9.6/share/java/frostwire: line 82: /nix/store/zhyaphyzbp3pz7zpaqn5zgvj7l0vhcna-frostwire-6.9.6/share/java/jre/bin/java: No such file or directory

/nix/store/zhyaphyzbp3pz7zpaqn5zgvj7l0vhcna-frostwire-6.9.6/share/java/jre/bin
******************************************************************
Something went wrong with FrostWire.
Maybe you're using the wrong version of Java?
(FrostWire is tested against and works best with with OpenJDK 11+)
The version of Java in your PATH is:
openjdk version "17.0.1" 2021-10-19
OpenJDK Runtime Environment (build 17.0.1+12-nixos)
OpenJDK 64-Bit Server VM (build 17.0.1+12-nixos, mixed mode, sharing)
```
