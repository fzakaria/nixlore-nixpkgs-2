From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] powerdns-admin: 0.3.0 -> 0.4.1
Date: Sat, 13 May 2023 15:56:53 +0000
Message-ID: <227642.c1546698080@nixpkgs.nixlore.dev>
In-Reply-To: <227642@nixpkgs.nixlore.dev>
References: <227642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227642#issuecomment-1546698080
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the references, I got tests working for all packages except for `flask-session-captcha`, where they fail with `RuntimeError: Working outside of application context`.
