From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Sat, 20 Mar 2021 19:20:43 +0000
Message-ID: <100057.c803449776@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-803449776
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #110536, the analog/digital clock widgets got broken on (only) wayland. :cry: 
Note that time of analog clock is incorrect and fixed. The digital clock is below the analog clock and it shows nothing.
![Screenshot_20210321_021850](https://user-images.githubusercontent.com/14816024/111883077-0262ff80-89f4-11eb-8725-964194b0ead3.png)
