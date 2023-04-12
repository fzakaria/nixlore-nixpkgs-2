From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: support for mac
Date: Wed, 12 Apr 2023 14:19:18 +0000
Message-ID: <225008.c1505364440@nixpkgs.nixlore.dev>
In-Reply-To: <225008@nixpkgs.nixlore.dev>
References: <225008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225008#issuecomment-1505364440
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but the title of the commit should be something like `osrm-backend: Fix build on darwin`, it needs to start with the attribute affected.

Also could you maybe put the luabind change into a separate commit? Forgot that you also did that.
