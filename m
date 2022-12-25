From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] python3Packages.torch, torch-bin: add patch for CVE-2022-45907
Date: Sun, 25 Dec 2022 18:05:14 +0000
Message-ID: <207621.c1364718810@nixpkgs.nixlore.dev>
In-Reply-To: <207621@nixpkgs.nixlore.dev>
References: <207621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207621#issuecomment-1364718810
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `libtorch-bin` looks like it's not vulnerable to CVE-2022-45907 because it doesn't contain any python components.
