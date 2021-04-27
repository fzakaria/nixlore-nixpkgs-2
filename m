From: "benshaw" <benshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Tue, 27 Apr 2021 12:44:23 +0000
Message-ID: <120352.c827577447@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-827577447
X-GitHub-Login: benshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

create a sample.opvn file [https://github.com/OpenVPN/openvpn/blob/master/sample/sample-windows/sample.ovpn](https://github.com/OpenVPN/openvpn/blob/master/sample/sample-windows/sample.ovpn)
run any command using this file, i have been using ```openvpn3 config-import --config sample.opvn```
