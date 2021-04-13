From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Tue, 13 Apr 2021 21:56:07 +0000
Message-ID: <95808.c819079456@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-819079456
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doh, running `rustup update` resolved my issue  
i had tried removing ~/.cargo, forgot about ~/.rustup  

thanks for the hint
