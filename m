From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 18:54:15 +0000
Message-ID: <148257.r822983651@nixpkgs.nixlore.dev>
In-Reply-To: <148257@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#pullrequestreview-822983651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to use nixpkgs.config to have a global flag to disable libsecret for all packages that use that.
