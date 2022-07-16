From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.HTTPDaemon: 6.01 -> 6.14, patch for CVE-2022-3108
Date: Sat, 16 Jul 2022 12:00:45 +0000
Message-ID: <181632.c1186165992@nixpkgs.nixlore.dev>
In-Reply-To: <181632@nixpkgs.nixlore.dev>
References: <181632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181632#issuecomment-1186165992
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you give the patches a `name =` that includes the CVE id it usually allows tools like vulnix to automatically consider them as fixed.
