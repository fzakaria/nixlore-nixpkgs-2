From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtdeclarative: revert "Patch for scrollbar regression"
Date: Tue, 25 Aug 2020 09:48:09 +0000
Message-ID: <96248.c679923851@nixpkgs.nixlore.dev>
In-Reply-To: <96248@nixpkgs.nixlore.dev>
References: <96248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96248#issuecomment-679923851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for discovering that this patch broke the build! I can confirm that qt5.qtquickcontrols builds fine now. But did you maybe push the picard update to the same branch by accident?
