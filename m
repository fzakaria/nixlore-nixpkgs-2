From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old NixOS QEMU VM disk images no longer work
Date: Fri, 18 Aug 2023 18:55:00 +0000
Message-ID: <249300.c1684317546@nixpkgs.nixlore.dev>
In-Reply-To: <249300@nixpkgs.nixlore.dev>
References: <249300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249300#issuecomment-1684317546
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qcow2 files can also be viewed as block devices with nbd: https://unix.stackexchange.com/questions/268460/how-to-mount-qcow2-image/598265#598265.
