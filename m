From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 13 Apr 2022 07:47:48 +0000
Message-ID: <153072.c1097668809@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1097668809
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew Thanks for your input! I did the small things for now. I will start on the configuration so that it will be according to RFC 42.

Furthermore I also started looking into compiling the usb kernel module as I would like to pass through some devices. And I also noticed that the nomachine client interface can't reach the server to display the status. I will also take a quick look into that.
