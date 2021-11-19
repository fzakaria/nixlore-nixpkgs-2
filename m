From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.PyChromecast: 9.3.1 -> 9.4.0
Date: Fri, 19 Nov 2021 13:45:36 +0000
Message-ID: <145875.c974085807@nixpkgs.nixlore.dev>
In-Reply-To: <145875@nixpkgs.nixlore.dev>
References: <145875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145875#issuecomment-974085807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks home-assistant: 

```
FAILED tests/components/cast/test_home_assistant_cast.py::test_service_show_view[pyloop]
```
