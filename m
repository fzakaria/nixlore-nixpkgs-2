From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add curl and libxml2 ld_library_path deps
Date: Tue, 07 Feb 2023 20:27:05 +0000
Message-ID: <213500.r1287950170@nixpkgs.nixlore.dev>
In-Reply-To: <213500@nixpkgs.nixlore.dev>
References: <213500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213500#pullrequestreview-1287950170
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would add a comment that those dependencies are needed for ReaPack to avoid removal of those in the future.
Looks good otherwise, thanks a lot!

Reviewed-by: ilian <ilian@users.noreply.github.com>
