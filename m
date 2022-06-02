From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stuntrally: Compilation fails with "reference to 'optional' is ambiguous"
Date: Thu, 02 Jun 2022 21:15:30 +0000
Message-ID: <175646.c1145348279@nixpkgs.nixlore.dev>
In-Reply-To: <175646@nixpkgs.nixlore.dev>
References: <175646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175646#issuecomment-1145348279
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting this issue @ThibaultLemaire. I have updated stuntrally to 2.6.2 and switched to gcc11 in #176001. This builds fine for me. Unfortunately I couldn't test if the game runs due to graphic driver issues on my side. Cloud you give it a try?
