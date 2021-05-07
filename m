From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Fri, 07 May 2021 14:39:44 +0000
Message-ID: <122023.c834466963@nixpkgs.nixlore.dev>
In-Reply-To: <122023@nixpkgs.nixlore.dev>
References: <122023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122023#issuecomment-834466963
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlok Thank you for testing the script!

Huh, that seems worth investigating. Do you think it would be smart to set that variable in the beginning of the script to prevent this from happening for other users?
