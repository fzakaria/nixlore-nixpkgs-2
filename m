From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox module: unable to pass third-party native messaging hosts
Date: Mon, 27 Nov 2023 07:36:09 +0000
Message-ID: <227303.c1827273744@nixpkgs.nixlore.dev>
In-Reply-To: <227303@nixpkgs.nixlore.dev>
References: <227303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227303#issuecomment-1827273744
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had an option for this for a while now. `programs.firefox.nativeMessagingHosts.packages`.
