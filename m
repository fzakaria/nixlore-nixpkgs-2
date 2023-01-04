From: "jonascarpay" <jonascarpay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Our Paint
Date: Wed, 04 Jan 2023 08:08:29 +0000
Message-ID: <208940.c1370596772@nixpkgs.nixlore.dev>
In-Reply-To: <208940@nixpkgs.nixlore.dev>
References: <208940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208940#issuecomment-1370596772
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ChengduLittleA Thanks for your work, I'm looking forward to playing around with this! The issue I run into is that Nix packages can't simply install fonts into the user directory. I want to patch in a different place to look for fonts, but I can't figure out what the best place for that would be. Any suggestions?
