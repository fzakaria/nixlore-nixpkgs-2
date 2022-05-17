From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activate-linux: init at unstable-2022-05-22
Date: Tue, 17 May 2022 15:36:04 +0000
Message-ID: <173391.c1129021207@nixpkgs.nixlore.dev>
In-Reply-To: <173391@nixpkgs.nixlore.dev>
References: <173391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173391#issuecomment-1129021207
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we should use the latest commit from master since this is a new project that is getting early fixes before getting new releases. Also I adjusted the X11 dependencies currently in my gist (https://gist.github.com/Kranzes/8c5e1bc8bfb3e3dfc6d253cfb4961e90). Notice that I added a `throw` in the license part until you decide on which one to use.
