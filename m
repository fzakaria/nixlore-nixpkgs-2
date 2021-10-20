From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add aws-crt-cpp
Date: Wed, 20 Oct 2021 06:25:15 +0000
Message-ID: <142300.c947366301@nixpkgs.nixlore.dev>
In-Reply-To: <142300@nixpkgs.nixlore.dev>
References: <142300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142300#issuecomment-947366301
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be more correct to move aws-crt-cpp to aws-sdk-cpp's propagatedBuildInputs
