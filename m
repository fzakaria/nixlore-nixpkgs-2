From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.9.1 -> 0.10.0
Date: Wed, 30 Aug 2023 23:55:14 +0000
Message-ID: <250235.r1603649360@nixpkgs.nixlore.dev>
In-Reply-To: <250235@nixpkgs.nixlore.dev>
References: <250235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250235#pullrequestreview-1603649360
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking fails with
```
[2023-08-30T23:52:30Z ERROR libsignal_service::websocket] SignalWebSocket: Websocket error: end of web request stream; socket closing
[2023-08-30T23:52:33Z ERROR libsignal_service::websocket] SignalWebSocket: Websocket error: SignalWebSocket: end of application request stream; socket closing
```
