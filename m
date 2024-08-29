From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove fixCmakeFiles
Date: Thu, 29 Aug 2024 14:07:23 +0000
Message-ID: <232522.c2317776742@nixpkgs.nixlore.dev>
In-Reply-To: <232522@nixpkgs.nixlore.dev>
References: <232522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-2317776742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still want to remove those few lines of shell since they cause really bad side effects but we probably need to fix some of the build failures.
