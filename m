From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: Fix 404 error
Date: Sun, 06 Sep 2020 14:27:38 +0000
Message-ID: <97286.c687804264@nixpkgs.nixlore.dev>
In-Reply-To: <97286@nixpkgs.nixlore.dev>
References: <97286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97286#issuecomment-687804264
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. As far as I can tell, `default.script` is identical in the new package, and that is the only file currently used.
