From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Tue, 13 Jun 2023 17:10:42 +0000
Message-ID: <234122.r1477689613@nixpkgs.nixlore.dev>
In-Reply-To: <234122@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#pullrequestreview-1477689613
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized the comments aren't super clear on where `propagatedSandboxProfile` doesn't work.
