From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ddclient: make nsupdate protocol usuable
Date: Thu, 13 Jan 2022 19:49:44 +0000
Message-ID: <154124.c1012455826@nixpkgs.nixlore.dev>
In-Reply-To: <154124@nixpkgs.nixlore.dev>
References: <154124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154124#issuecomment-1012455826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/commit/1024571d35ac1d3329e8475c7b5e78c345230dab I fixed some race conditions that broke dynamic user in some cases. What is the full restart log, when you run an upgrade?
