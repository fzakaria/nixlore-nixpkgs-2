From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add openjdk15
Date: Mon, 23 Nov 2020 11:19:38 +0000
Message-ID: <100403.c732097739@nixpkgs.nixlore.dev>
In-Reply-To: <100403@nixpkgs.nixlore.dev>
References: <100403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100403#issuecomment-732097739
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick test:

- AWT Hello World: OK
- Swing Hello World: OK
- JFX Hello World: OK
- JFX MediaPlayer: Failed

Sample code: https://github.com/taku0/JavaSample/tree/4086d84efd8041d09f0075a9f7c6fe936553c130
