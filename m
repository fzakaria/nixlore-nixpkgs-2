From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 09:30:34 +0000
Message-ID: <186917.c1216392891@nixpkgs.nixlore.dev>
In-Reply-To: <186917@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#issuecomment-1216392891
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw https://github.com/NixOS/nixpkgs/pull/185255, which also packages vosk(-api), but uses upstream Kaldi (with a minimal amount of patches) instead of using alpha cephei’s fork. Is that approach preferable?
