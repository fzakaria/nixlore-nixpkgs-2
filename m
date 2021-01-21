From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: 1.8.7 -> 1.8.8
Date: Thu, 21 Jan 2021 09:02:35 +0000
Message-ID: <109866.c764487675@nixpkgs.nixlore.dev>
In-Reply-To: <109866@nixpkgs.nixlore.dev>
References: <109866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109866#issuecomment-764487675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog

```
  + New HOBYM Crux telescope driver (#1295)
  + New Rainbow focuser driver (#1304)
  + New ActiveFocuser driver release (#1301)
  + 10Micron: UnattendedFlip handling, implements #1276 (#1298)
  + Bugfix/sat track lx200 julian day (#1305)
  + Improved serial port auto-search.
  + Refactor/satellite tracking properties -> Moving properties to a higher abstraction layer (#1300)
  + SkyWatcher Alt-Az driver improvements.
  + Indibase/refactoring - update INDI::Property (#1302)
  + Update of SmartFocus driver (#1275)
  + Add new helper methods to the AlignmentSubsystemForDrivers (Alt/Az) (#1308)
  + Streammanager/chrono - Fix the 24h time limit. (#1278)
  + Fix remote driver not sending properties to upstream server
  + Delay calculation in indicommon and indicorrelator (#1277)
  + Indidriver/refactoring - fix memory leak, increase performance (#1281)
  + Streammanager/refactoring (#1280)
  + Move absolute position bugfix (#1285)
  + Use of the common mkpath function (#1288)
  + Sesto Senso 2: Support for displaying 12V input voltage. (#1289)
  + Add Microsoft LifeCam Cinema to pixelSizeInfo (#1314)
  + Sesto Senso 2: Log & display firmware version (#1292)
  + fix: inline methods that use unlinked functions (#1312)
```
