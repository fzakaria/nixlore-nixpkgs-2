From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reportlab: drop tests on aarch64-darwin
Date: Fri, 16 Sep 2022 09:13:34 +0000
Message-ID: <191460.c1249122686@nixpkgs.nixlore.dev>
In-Reply-To: <191460@nixpkgs.nixlore.dev>
References: <191460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191460#issuecomment-1249122686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra it failed just on aarch64-darwin.  I had checked specifically, as it seemed weird.  Theoretically it might be something around changes on our builders in there.
