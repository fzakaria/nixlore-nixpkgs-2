From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: include lldb libs instead of just the executable
Date: Wed, 21 Sep 2022 21:54:08 +0000
Message-ID: <192144.c1254266439@nixpkgs.nixlore.dev>
In-Reply-To: <192144@nixpkgs.nixlore.dev>
References: <192144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192144#issuecomment-1254266439
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lldbfrontend seems to be a binary thats part of the rust extension, so patching seems like the only option here
