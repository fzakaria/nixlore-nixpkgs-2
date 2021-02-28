From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor-browser: 404 error when downloading the source
Date: Sun, 28 Feb 2021 12:30:58 +0000
Message-ID: <114643.c787444930@nixpkgs.nixlore.dev>
In-Reply-To: <114643@nixpkgs.nixlore.dev>
References: <114643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114643#issuecomment-787444930
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually happens because they have published a newer version -they don't keep the older downloads around.

Isn't Hydra supposed to cache these downloads until the browser update gets to Nixpkgs?
