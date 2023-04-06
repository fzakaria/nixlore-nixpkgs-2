From: "tarunKoyalwar" <tarunKoyalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alterx: init at 0.0.1
Date: Thu, 06 Apr 2023 18:57:25 +0000
Message-ID: <224645.c1499488066@nixpkgs.nixlore.dev>
In-Reply-To: <224645@nixpkgs.nixlore.dev>
References: <224645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224645#issuecomment-1499488066
X-GitHub-Login: tarunKoyalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IndeedNotJames , yeah, no worries It was not a critique from my end too , just wanted to know nixOs better we actually intend to use nixOs for our usecase https://github.com/projectdiscovery/gozero/issues/6 . so its great that pd tools are part of nixpkgs .

yeah it is known that maintainers do patch the update flags as we have seen it done with nuclei in kali , gitlab etc and we are ok with that and our goal is not replacing `package managers` so all good on that front , Thanks for the the compile flag / build tag suggestion . It seems like a great solution . I will raise the issue internally to check if we can do that . 

also @IndeedNotJames , does nixpkgs have some sort of automation to check/pull latest versions of packages . if so does it support a custom endpoint for pulling latest version of a tool
