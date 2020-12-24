From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Thu, 24 Dec 2020 03:34:46 +0000
Message-ID: <104689.c750724427@nixpkgs.nixlore.dev>
In-Reply-To: <104689@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#issuecomment-750724427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, it doesn't update vendorSha256. I checked each one individually for 13.6.1, but we should add something for that to the update script.
