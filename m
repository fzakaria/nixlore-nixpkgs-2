From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.5.2 -> 3.5.3
Date: Mon, 10 May 2021 21:16:57 +0000
Message-ID: <122482.c837357153@nixpkgs.nixlore.dev>
In-Reply-To: <122482@nixpkgs.nixlore.dev>
References: <122482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122482#issuecomment-837357153
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized and fixed why kstars has been refusing to build on aarch64, stellarsolver and kstars should build fine. I dont have an arm system to test on though.
