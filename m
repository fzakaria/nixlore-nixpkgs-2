From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: add update script
Date: Fri, 17 Mar 2023 18:50:13 +0000
Message-ID: <221694.c1474270306@nixpkgs.nixlore.dev>
In-Reply-To: <221694@nixpkgs.nixlore.dev>
References: <221694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221694#issuecomment-1474270306
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid this won't work, the update script should also update the hashes (via `update-source-version`)...
