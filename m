From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Thu, 02 Mar 2023 21:07:48 +0000
Message-ID: <168414.c1452547104@nixpkgs.nixlore.dev>
In-Reply-To: <168414@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#issuecomment-1452547104
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I think I had those variables set (I'll double-check), I had an error from Java that looked just like this issue : https://github.com/NixOS/nixpkgs/issues/12472 

The workaround mentioned did not work.

Using an old version of `burpsuite 2021.12` that was installed previously, I did not encounter this error on Wayland, but upgrading burpsuite to the unstable `2023.1.2` version.

I also don't have any license for `burpsuite pro`, but I'll see what I can achieve on this PR, I'm not very knowledgeable in Nix as of now.
If I have any question on what has been done so far in this PR, would you be okay to answer them @madonius ?
