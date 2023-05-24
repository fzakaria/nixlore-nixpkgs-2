From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: add setup-hook for unpacking .deb files
Date: Wed, 24 May 2023 19:42:49 +0000
Message-ID: <225504.c1561832207@nixpkgs.nixlore.dev>
In-Reply-To: <225504@nixpkgs.nixlore.dev>
References: <225504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225504#issuecomment-1561832207
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 sure! Since we're on the topic, wanted to double check if there was any reason to switch from `fetchurl` to `fetchzip` as part of the change.
