From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] mastodon: 4.0.2 -> 4.0.3
Date: Tue, 21 Mar 2023 05:03:25 +0000
Message-ID: <222233.c1477288086@nixpkgs.nixlore.dev>
In-Reply-To: <222233@nixpkgs.nixlore.dev>
References: <222233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222233#issuecomment-1477288086
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem with cert-ca:
```
ca # [   10.867997] step-ca[917]: 2023/03/20 20:15:24 net/http/server.go:3228: http: TLS handshake error from [::1]:43994: EOF
```
