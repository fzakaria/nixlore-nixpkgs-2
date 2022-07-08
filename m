From: "slashformotion" <slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Fri, 08 Jul 2022 18:17:44 +0000
Message-ID: <179893.c1179251673@nixpkgs.nixlore.dev>
In-Reply-To: <179893@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#issuecomment-1179251673
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the app, you will need to set the linker flags manually if you build the app yourself. See the makefile and https://goenning.net/2017/01/25/adding-custom-data-go-binaries-compile-time/ to learn more. 

If you need more info, please ask in a discution [here](https://github.com/slashformotion/radioboat/discussions)
