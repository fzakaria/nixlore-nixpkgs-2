From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Fri, 30 Oct 2020 12:38:58 +0000
Message-ID: <101369.c719528331@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-719528331
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. My system is now running with these changes, although I had to rebase it onto master at d420c85a5593866939e5fe72ee9396bbf271bc92. 

I also made some changes, Kile now uses latest Qt f9852ef7343fba0fa67a8cf997d5bc86bb2e019b and so does kdeconnect f8e99501c91e46688b475e33aa3587d6111dc426. Please cherry-pick those from my repo.
