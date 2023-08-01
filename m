From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS iso doesn't boot, but other distros work.
Date: Tue, 01 Aug 2023 18:28:28 +0000
Message-ID: <244673.c1660865826@nixpkgs.nixlore.dev>
In-Reply-To: <244673@nixpkgs.nixlore.dev>
References: <244673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244673#issuecomment-1660865826
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering this as well when attempting to create a VMware Workstation VM using UEFI. At my work we create a custom NixOS ISO that's intended for use in UEFI mode, and sometime within the last month or so it stopped booting. 

Screenshot of VMware bug:
![image](https://github.com/NixOS/nixpkgs/assets/5241169/8f0d1f48-4082-4ba7-add1-46d8a623065f)

Does any know what's going on?
