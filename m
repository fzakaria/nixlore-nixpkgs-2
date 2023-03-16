From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Thu, 16 Mar 2023 17:36:03 +0000
Message-ID: <202692.c1472423575@nixpkgs.nixlore.dev>
In-Reply-To: <202692@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#issuecomment-1472423575
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not expect the thumbnailers to be used for anything. I guess the only place that could use them is the file chooser but that is used through portal so it will not see thumbnailers defined in the app.
