From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: init at unstable-2023-05-31
Date: Sat, 24 Jun 2023 09:44:25 +0000
Message-ID: <239462.c1605341326@nixpkgs.nixlore.dev>
In-Reply-To: <239462@nixpkgs.nixlore.dev>
References: <239462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239462#issuecomment-1605341326
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try the nvidia vaapi driver, but wl-screenrec seems to expect vaapi which nvidia doesn't provide by default.
