From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: Add back qtWrapperArgs
Date: Tue, 16 Mar 2021 12:59:59 +0000
Message-ID: <116408.c800237490@nixpkgs.nixlore.dev>
In-Reply-To: <116408@nixpkgs.nixlore.dev>
References: <116408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116408#issuecomment-800237490
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and works for me! Fixes the not asking for password problem. It segfaulted but I had to remove the cache and then it worked.
