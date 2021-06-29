From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-cli does not work with esp32-toolchain
Date: Tue, 29 Jun 2021 15:50:10 +0000
Message-ID: <128604.c870715958@nixpkgs.nixlore.dev>
In-Reply-To: <128604@nixpkgs.nixlore.dev>
References: <128604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128604#issuecomment-870715958
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get esp32 working with my arduino-ci tool at some point. Here's the commit where I removed that feature because it was complicated: https://github.com/pololu/arduino-ci/commit/68512ac8703f914ee6b79042bc9651df21aab9c5
