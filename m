From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vimplugin update to fix coc
Date: Wed, 01 Jun 2022 20:04:12 +0000
Message-ID: <175324.c1144079864@nixpkgs.nixlore.dev>
In-Reply-To: <175324@nixpkgs.nixlore.dev>
References: <175324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175324#issuecomment-1144079864
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seanparsons, I'm sorry I have no idea what the process is for releases, I just know it will be automatically merged in unstable once hydra completes a successful build that includes this.

Also note that this PR broke another plugin (markdown-preview-nvim) because I messed up a bit with the updating process, the fix is on its way at #175708.
