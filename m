From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.22 -> 1.5.23
Date: Fri, 27 Nov 2020 23:46:09 +0000
Message-ID: <100973.c735012582@nixpkgs.nixlore.dev>
In-Reply-To: <100973@nixpkgs.nixlore.dev>
References: <100973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100973#issuecomment-735012582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1.5.23
@fujiwarat fujiwarat released this on Sep 29 · 5 commits to master since this release

Features & Bug Fixes:

Generate simple.xml with denylist 6042974 508527d 37db75b 6879879 59b902a 568d58d 6ed34f3 5959d6f 5d67a28 394d9a8 ed7bc8d e938846 3aa670e 0d90da4 e4dd6d1
Accept xdigits only for Unicode typing a440942
Update emoji-parser with CLDR emoji annotation release-31-0-1 9a9f828
Update ibusunicodegen.h with unicode-ucd 13.0.0 e10fc89
Delete deprecated ENABLE_APPINDICATOR_ENGINE_ICON check aa3a9f0
Fix SEGV 02105c4 f591381
Fix some errors in ibus-desktop-testing-runner 7b0d091 8da0167
Refactor source files 0b9d936 0ad5e9a
Fix string formats in translatable strings 7caead1 f8c468a ce865f6
Code Contributors:

Use WAYLAND_DISPLAY on Wayland sessions to make up IBus socket name (Carlos Garnacho) 8ce2520
Skip parsing of compose sequence with invalid keysyms (Neil Shepperd) 0da3cec
Tell Pango about the engine language in the candidate panel (Aaron Muir Hamilton) 3f098dc 79a09f1
Fix for several error spotted by static analyzer (ntfs.hard) 00adea6
Remove glib_check_version() in gtk immodule (Changwoo Ryu) 5765bfd
Build the Emoji dictionaries in parallel (Changwoo Ryu) 59d0de4
Translation Contributors:

Update translation (Chinese (Simplified)) (Tian Shixiong) 5671a28 3b64d4a
Update translation (Chinese (Simplified)) (Boyuan Yang) c1a8204
Update translation (Chinese (Simplified)) (Whired Planck) ea27a8b
Update translation (Chinese (Traditional)) (Yi-Jyun Pan) 80f50a7
Update translation (Danish) (scootergrisen) 2858c2b cbc956b 9d386d9 38a7295
Update translation (Finnish) (Jiri Grönroos) e933cc9
Update translation (French) (Jean-Baptiste Holcroft) 3b089a4
Update translation (German) (Mike FABIAN) 6662b8e
Update translation (Hebrew) (Yaron Shahrabani) 61feeed 9f455b4
Update translation (Hungarian) (Balázs Meskó) 3d636ac
Update translation (Japanese) e5b014b
Update translation (Korean) (Changwoo Ryu) 920fa49
Update translation (Norwegian Bokmål) (Allan Nordhøy) 372bc3b
Update translation (Odia) (Ankit Behera) 39f6761
Update translation (Polish) (Piotr Drąg) 7e469b5
Update translation (Spanish) (Emilio Herrera) e491e20
Update translation (Swedish) (Allan Nordhøy) 79f0557
Update translation (Swedish) (Göran Uddeborg) cd06395
Update translation (Turkish) (Oğuz Ersen) c17b51b 8a40f5c
Update translation (Ukrainian) (Yuri Chornoivan) 700ef87
Update translation (Urdu) (Shehroz Kaleem) 55795f4
```
