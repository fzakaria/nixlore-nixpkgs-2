From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: init at 1.0.1
Date: Thu, 03 Sep 2020 16:49:48 +0000
Message-ID: <96934.c686619897@nixpkgs.nixlore.dev>
In-Reply-To: <96934@nixpkgs.nixlore.dev>
References: <96934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96934#issuecomment-686619897
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened some 3d models and it works fine (except that it's compiled without the -r flag for ray tracing due to VTK not being compiled with necessary support).  Same issue on non-NixOS Linux, but works on OS X.
