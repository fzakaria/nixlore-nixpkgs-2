From: "daniels" <daniels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] python3Packages.torch: fix build on darwin
Date: Fri, 20 Jan 2023 06:44:16 +0000
Message-ID: <209384.c1397982245@nixpkgs.nixlore.dev>
In-Reply-To: <209384@nixpkgs.nixlore.dev>
References: <209384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209384#issuecomment-1397982245
X-GitHub-Login: daniels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This simple fix would be very appreciated. Would fix the unfortunate situation on MacOS where PyTorch is broken on stable and Jupyter is broken on unstable.
