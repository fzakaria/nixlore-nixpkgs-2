From: "ucyo" <ucyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup does not work when installed through `environment.systemPackages`
Date: Mon, 06 Feb 2023 18:06:16 +0000
Message-ID: <99301.c1419523660@nixpkgs.nixlore.dev>
In-Reply-To: <99301@nixpkgs.nixlore.dev>
References: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301#issuecomment-1419523660
X-GitHub-Login: ucyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pauan @Munksgaard Thanks for the update. I udpated the `systemPackages` by removing `cargo`. I think my setup is from like two years ago. And there might have been changes in the meantime. But which use case would need `cargo` without `rustup`? Can not think of any...
