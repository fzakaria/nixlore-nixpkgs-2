From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.rdkit` is broken on aarch64-darwin
Date: Thu, 02 Dec 2021 03:18:18 +0000
Message-ID: <148227.c984255540@nixpkgs.nixlore.dev>
In-Reply-To: <148227@nixpkgs.nixlore.dev>
References: <148227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148227#issuecomment-984255540
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on, for example, https://github.com/NixOS/nixpkgs/pull/116968#issuecomment-803161111, it seems like it has worked on aarch64-linux in the past. Nvm, I think I see the relevant upstream commit. Should be straightforward.
