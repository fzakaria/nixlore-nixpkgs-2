From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python3Packages.pillow: add patches for multiple vulnerabilities
Date: Sat, 03 Apr 2021 11:29:33 +0000
Message-ID: <118097.c812852355@nixpkgs.nixlore.dev>
In-Reply-To: <118097@nixpkgs.nixlore.dev>
References: <118097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118097#issuecomment-812852355
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed additional patch for CVE-2021-25287 & CVE-2021-25288, which are the only issues from 8.2.0 that are more serious than resource-exhaustion DoS.
