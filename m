From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 22:13:01 +0000
Message-ID: <130310.c881044972@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881044972
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, why does it seems empty, it clearly contains stuff?
```
nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0
├── base-0.4.0
│   ├── Control
│   │   ├── App
│   │   │   ├── Console.ttc
│   │   │   └── FileIO.ttc
│   │   ├── Applicative
│   │   │   └── Const.ttc
│   │   ├── App.ttc
│   │   ├── Monad
│   │   │   ├── Either.ttc
│   │   │   ├── Error
│   │   │   │   ├── Either.ttc
│   │   │   │   └── Interface.ttc
│   │   │   ├── Identity.ttc
│   │   │   ├── Maybe.ttc
│   │   │   ├── Reader
│   │   │   │   ├── Interface.ttc
│   │   │   │   └── Reader.ttc
│   │   │   ├── Reader.ttc
│   │   │   ├── RWS
│   │   │   │   ├── CPS.ttc
│   │   │   │   └── Interface.ttc
│   │   │   ├── RWS.ttc
│   │   │   ├── State
│   │   │   │   ├── Interface.ttc
│   │   │   │   └── State.ttc
│   │   │   ├── State.ttc
│   │   │   ├── ST.ttc
│   │   │   ├── Trans.ttc
│   │   │   ├── Writer
│   │   │   │   ├── CPS.ttc
│   │   │   │   └── Interface.ttc
│   │   │   └── Writer.ttc
│   │   └── WellFounded.ttc
│   ├── Data
│   │   ├── Bifoldable.ttc
```
