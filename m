From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildDotnetModule: wrap executables in preFixup
Date: Wed, 12 Jan 2022 01:29:31 +0000
Message-ID: <154677.c1010538661@nixpkgs.nixlore.dev>
In-Reply-To: <154677@nixpkgs.nixlore.dev>
References: <154677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154677#issuecomment-1010538661
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix build failure of opentracker on darwin:

> Specified binary "OpenTracker" is either not an executable, or does not exist!


https://logs.nix.ci/?key=nixos/nixpkgs.154677&attempt_id=a3273c24-6e78-4709-915d-aad261f7fa91
