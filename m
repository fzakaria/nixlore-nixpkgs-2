From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs inside docker image using dockerTools.buildImage cannot start in NixOS (but starts in Ubuntu)
Date: Tue, 10 May 2022 04:53:19 +0000
Message-ID: <170279.c1121930692@nixpkgs.nixlore.dev>
In-Reply-To: <170279@nixpkgs.nixlore.dev>
References: <170279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170279#issuecomment-1121930692
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look like this docker bug affects Ubuntu 22.04 too, see https://github.com/Tzahi12345/YoutubeDL-Material/pull/610. However that could be a CI/CD option.
