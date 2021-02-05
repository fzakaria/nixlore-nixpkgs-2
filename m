From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/venus: drop module since quite old and gets no updates
Date: Fri, 05 Feb 2021 07:19:17 +0000
Message-ID: <111714.c773846471@nixpkgs.nixlore.dev>
In-Reply-To: <111714@nixpkgs.nixlore.dev>
References: <111714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111714#issuecomment-773846471
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h Done, but in a different order. I figured first removing the module and then removing the package does not break things, since the module depends on the package. 
Happy to change the order though if I missed something
