From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at <Updating>
Date: Tue, 22 Sep 2020 16:35:43 +0000
Message-ID: <96961.c696837926@nixpkgs.nixlore.dev>
In-Reply-To: <96961@nixpkgs.nixlore.dev>
References: <96961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96961#issuecomment-696837926
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in a year-or-two, we might just be using flakes for applications like this. So that nixpkgs is small and stable. And then just opt-in to flakes that have large dependency sets.
