From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Sun, 27 Dec 2020 13:46:06 +0000
Message-ID: <107556.c751469820@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-751469820
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `leaveDotGit` is (hopefully) on its way out anyway: https://github.com/NixOS/nixpkgs/issues/8567
