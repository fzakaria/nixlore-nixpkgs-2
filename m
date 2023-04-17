From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.10.14
Date: Mon, 17 Apr 2023 13:56:47 +0000
Message-ID: <226518.c1511403994@nixpkgs.nixlore.dev>
In-Reply-To: <226518@nixpkgs.nixlore.dev>
References: <226518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226518#issuecomment-1511403994
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, ivpn-ui requires ivpn (cli package) and ivpn-service to be running in the background. We need to merge https://github.com/NixOS/nixpkgs/pull/226514 before merging this one.
