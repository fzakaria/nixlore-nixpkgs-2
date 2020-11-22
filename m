From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Sun, 22 Nov 2020 21:38:42 +0000
Message-ID: <102594.c731851239@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-731851239
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/104474, I foresee that we'd have <~20 packages that have to use qt514. After that will be done, It'll be easier to think of a more sophisticated way to handle the qt versions of the styles handled in this module.
