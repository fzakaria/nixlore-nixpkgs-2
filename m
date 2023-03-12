From: "hostops" <hostops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot freezes at Starting WPA supplicant
Date: Sun, 12 Mar 2023 18:40:35 +0000
Message-ID: <208881.c1465270190@nixpkgs.nixlore.dev>
In-Reply-To: <208881@nixpkgs.nixlore.dev>
References: <208881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208881#issuecomment-1465270190
X-GitHub-Login: hostops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm having the same issue with my Lenovo Yoga 9000s. It keeps freezing up and showing different "Starting <service>" messages in the last log whenever I try different configurations. Unfortunately, I can't seem to find anything helpful in the logs. It happened to me earlier today when I was just rebuilding my configuration, and I didn't even change anything significant. My configuration from yesterday was working just fine, so it's probably due to some updated packages. Right now, I'm on the 22.11 branch with the same version for home-manager.
