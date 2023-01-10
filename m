From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: 2.2.0 -> 2.3.0
Date: Tue, 10 Jan 2023 08:03:57 +0000
Message-ID: <210002.c1376868889@nixpkgs.nixlore.dev>
In-Reply-To: <210002@nixpkgs.nixlore.dev>
References: <210002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210002#issuecomment-1376868889
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the package. Works well. According to the [changelog](https://github.com/eProsima/Fast-DDS-Gen/releases/tag/v2.3.0), most changes are related to Windows. A non-Windows change - addition of `noexpect` is visible in code generated in my tests.
