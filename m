From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauri-mobile: init at unstable-2023-04-25
Date: Tue, 13 Jun 2023 22:29:29 +0000
Message-ID: <228178.c1590138659@nixpkgs.nixlore.dev>
In-Reply-To: <228178@nixpkgs.nixlore.dev>
References: <228178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228178#issuecomment-1590138659
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build an apk, finally!  But I ended up copying this and the tauri nix file out of nixpkgs into my own project and editing the versions to the newest.  Turns out the directions I was following for build didn't match the tauri-mobile I got from here. That project is moving pretty fast.  Also had to fork their project so I could update the Cargo.lock.
