From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is not serving files
Date: Sat, 06 Mar 2021 15:16:01 +0000
Message-ID: <115208.c791970062@nixpkgs.nixlore.dev>
In-Reply-To: <115208@nixpkgs.nixlore.dev>
References: <115208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115208#issuecomment-791970062
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-built my configuration (with minimal adjustments because of renamed attributes and such) with 32b46dd897ab2143a609988a04d87452f0bbef59 and it works fine. I believe that whatever broke it happened between 32b46dd897ab2143a609988a04d87452f0bbef59 and ae47c79479a086e96e2977c61e538881913c0c08.
