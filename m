From: "flintflump" <flintflump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Crashes in GNOME
Date: Fri, 16 Dec 2022 20:38:35 +0000
Message-ID: <140853.c1355572699@nixpkgs.nixlore.dev>
In-Reply-To: <140853@nixpkgs.nixlore.dev>
References: <140853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140853#issuecomment-1355572699
X-GitHub-Login: flintflump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I parallelly raised an issue in evolution-ews if the crashing function could be replaced by the one in evolution-ews, but it doesn't seem that this will solve the problem in the long term (or at all).

Would the proposed solution of using the `GSETTINGS_SCHEMA_DIR` variable be viable here?
