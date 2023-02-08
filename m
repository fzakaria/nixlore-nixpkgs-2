From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: win-virtio erased
Date: Wed, 08 Feb 2023 06:28:38 +0000
Message-ID: <211106.c1422082326@nixpkgs.nixlore.dev>
In-Reply-To: <211106@nixpkgs.nixlore.dev>
References: <211106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211106#issuecomment-1422082326
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu win-virtio has no link in /run/current-system/sw/ and collect-garbage -d remove uncompressed dir within on version of the package.
The problem is not solved.
