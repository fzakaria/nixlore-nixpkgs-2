From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.13 -> 2.3.14, dovecot_pigeonhole: 0.5.13 -> 0.5.14
Date: Sat, 06 Mar 2021 15:51:07 +0000
Message-ID: <115153.c791975629@nixpkgs.nixlore.dev>
In-Reply-To: <115153@nixpkgs.nixlore.dev>
References: <115153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115153#issuecomment-791975629
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 LGTM, except usually we prefer to have only one file touched per commit (the last soft-coded version touched two). Can you split the commit (could be squashed into the original commits)
