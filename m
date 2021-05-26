From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] wordpress: 5.6.2 -> 5.6.4
Date: Wed, 26 May 2021 19:00:19 +0000
Message-ID: <124517.c849039928@nixpkgs.nixlore.dev>
In-Reply-To: <124517@nixpkgs.nixlore.dev>
References: <124517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124517#issuecomment-849039928
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways I would suggest that I open a separate PR that changes this to `head -c 64 /dev/urandom | base64 --wrap=0`.  What do you think?
