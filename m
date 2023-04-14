From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ungoogled-chromium,chromium+llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com, fix various update script issues
Date: Fri, 14 Apr 2023 15:06:02 +0000
Message-ID: <225281.c1508738049@nixpkgs.nixlore.dev>
In-Reply-To: <225281@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281#issuecomment-1508738049
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested both scripts, they work fine now. The latest commit fixed the problem with the update script trying to pull windows only releases.
