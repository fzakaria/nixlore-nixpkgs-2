From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.standard: init at 17.1.0
Date: Wed, 13 Sep 2023 17:52:23 +0000
Message-ID: <253625.rc1324870501@nixpkgs.nixlore.dev>
In-Reply-To: <253625.rc1320753522@nixpkgs.nixlore.dev>
References: <253625@nixpkgs.nixlore.dev> <253625.rc1320753522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253625#discussion_r1324870501
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/standard/package-lock.json b/pkgs/development/tools/standard/package-lock.json

I guess you have to remove that file. In your PR/issue you should argue why having a lock file is worth it.
