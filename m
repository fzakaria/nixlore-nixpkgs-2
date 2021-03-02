From: "pinkisemils" <pinkisemils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad 2021.1 cannot connect to server
Date: Tue, 02 Mar 2021 14:39:39 +0000
Message-ID: <113589.c788955681@nixpkgs.nixlore.dev>
In-Reply-To: <113589@nixpkgs.nixlore.dev>
References: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589#issuecomment-788955681
X-GitHub-Login: pinkisemils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a [bug](https://github.com/mullvad/mullvadvpn-app/issues/2457) with the daemon itself. I was wondering if @felschr could share more of their config to see how to trigger the issue. A minimal [config](https://gist.github.com/b616f4f3b7d42919e3b2f82cd9c5eff0) is not able to reproduce the issue.
