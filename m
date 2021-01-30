From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Sat, 30 Jan 2021 02:17:59 +0000
Message-ID: <98030.c770139592@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-770139592
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Updated to Raylib 3.5.0.
* Removed CMake patch to fix building as it was merged upstream.
* Remove the "hardeningDisable" as this is fixed upstream.
