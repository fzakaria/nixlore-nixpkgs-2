From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-spy: init at 0.3.3
Date: Mon, 23 Nov 2020 22:14:30 +0000
Message-ID: <104695.c732456701@nixpkgs.nixlore.dev>
In-Reply-To: <104695@nixpkgs.nixlore.dev>
References: <104695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104695#issuecomment-732456701
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with nix-review. It built fine, and I was able to confirm that it works (I checked py-spy top -p <pid> pointing at a python3.9 process in another shell)
