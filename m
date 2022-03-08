From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/hadoop: module and package improvements
Date: Tue, 08 Mar 2022 11:36:19 +0000
Message-ID: <154004.c1061686124@nixpkgs.nixlore.dev>
In-Reply-To: <154004@nixpkgs.nixlore.dev>
References: <154004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154004#issuecomment-1061686124
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes should be backwards-compatible, with the exception of openFirewall. There are some minor changes to the defaults too, but nothing breaking. I'll add that to release notes.
