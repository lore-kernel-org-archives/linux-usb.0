Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210829;
	b=bLIVJPL5nwIBmP5jBr9Wt6Mve63R8paxDbc8nKhFb7OJO/kL3iXIhZ3N7HV6WSD0kRq6
	 XsBfi6INF0Zy79sZuLNVXLgVqrwjySKza84yd2jCDT/+I0t6BMD13jvRTASK7SWY1oKtX
	 pyP9NXBBXAaAGDgkLMTrf1MdjBP0/FQgy55Pmj0z/N1wUAgeELRfpZXA0S1d1k9o1NlWr
	 YaP0FbWVxITFz/LrRsLmYcpZIg3tGLpYmmIVE2BxMmZfYNAPRSlT0uXtU/TgYJV+S/lKu
	 +YVoSFkhtTqWUTaF3F+GLkA3xAVR7f4mCrSN9w8YaYzlcledwY0NO3AUaLWbg16Rz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=K0t68+dNzezR26rwWiL7eeiyOnBC+zXvvFaZOZAizjM=;
	b=x90UsHvCUyZD3Rb+pTkb6s/U82uVC2NCjeux1i7UNuyfHelhnzBQWUGgRuec3DnTDSBS
	 pKOLDHxMUEtJK7pV17nl5iUlRjnXNSw1sdpDyasHITuqeFZeVZLCOm7oaMQj9DSiEaLcS
	 qaBiACy+4ZSwqC1Q92ryxPk40RHHLWjZyXRC2mhYUKwPf/2+/2Frri3hKkHr7rLQ48Mjt
	 saIuGwWAtQbpPjl0T1D1p+ZEdiXIzjxoW1XOVxmEvTIBRpxleuORJ+8q58hyWKs67YApP
	 bDKpkcFD75ZrEUkC87AfcAYfvEfYcykzkBT1avgqCNnoGYbPMLJ6Lvem8oS/5n3t1hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=GpkSvqb6;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00684606A327;
	Mon, 14 Dec 2026 01:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00684606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=GpkSvqb6
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 2fe217649f94253429f52739;
	Mon, 14 Dec 2026 02:13:20 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797210800; bh=K0t68+dNzezR26rwWiL7eeiyOnBC+zXvvFaZOZAizjM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=GpkSvqb6VcoosLqbcdsQDdGLqU4kVn3kdmU/+pgVRTgQx6JfmlveH+JvUgwkshZO6
	 G7Qqv15NxrMZpyj81HJK140zBeNRyB2SqjUU5mzhm7RvbTQsBgXaWZs1sTom2SmoMJ
	 lPARl09HBUWTByT5Tfp+G0COEqN8o1hicjVl0u6pvPcreY4BREnP5OvPF8bne2twXF
	 kgcI/MLAvGGh8xIGvJ3e6AhWw/wvt8eTj4cBQxD1V5MD213+uX5Zivfb1BWK+W7i7f
	 z0wuidBbo8j+APHOtUrBKcxXhlGjBRBdhi+TmhnykfIk6BcopExDPE5MMBIno/83aw
	 N/6Ok/52wg/lQ==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-d844dc688-9jx8f (szn-email-smtpd/2.1.8) with ESMTPA
	id dc28ddc6-90e7-4d06-9186-eafdffa27abf;
	Mon, 14 Dec 2026 02:13:06 +0100
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Proch=C3=A1zka?= <tomas.prochazka1884@seznam.cz>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 0/2] USB: read strings before config descriptors for ShanWan pads
Date: Mon, 14 Dec 2026 02:12:19 +0100
Message-ID: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain ShanWan gamepads have multiple modes, each imitating a different
kind of controller. Experimentation shows that they decide which mode to
switch to based on how the OS interacts with them. Specifically, when
plugged into Linux, the controller currently ends up in Android mode
(2563:0526, where rumble does not work) and when plugged into Windows 11,
it ends up in Xbox 360 mode (045e:028e, where rumble does work).

USB traffic captured on Windows 11 shows several differences from Linux.
Testing shows that the relevant one is the order of the descriptor
requests: Linux reads the string descriptors last, right before
SET_CONFIGURATION, while Windows reads the device and configuration
descriptors again after the strings. The rule appears to be that if a
string descriptor is the last descriptor read before SET_CONFIGURATION,
the controller falls back to Android mode.

I initially thought, based on USBPcap, that Windows 11 does not read any
strings before SET_CONFIGURATION, and delaying the string reads until
after SET_CONFIGURATION did make the controller switch into the right
mode. However, capturing Windows 11 in QEMU showed that, at least once
the controller has switched to 045e:028e, Windows does read the product
string before SET_CONFIGURATION, but also reads the device and
configuration descriptors again afterwards, still before
SET_CONFIGURATION. USBPcap does not show all of enumeration (see also
commit 152f174a1361 ("usb: core: Add quirk for 255-bytes initial config
read")). The host enumerates the controller before passing it to the VM,
so the 2563:0575 stage could not be captured this way. More detailed
testing with a custom kernel build confirmed this: the controller falls
back to Android mode with only one of the standard strings read between
the configuration descriptors and SET_CONFIGURATION, with the strings in
the same order as Windows reads them, and with GET_STATUS sent before
SET_CONFIGURATION. It ends up in Xbox 360 mode if the configuration
descriptor is read again after the strings, or if the strings are read
before it. Thus, I chose to add a quirk that reads the strings before
the configuration descriptors, which is the simpler option: it only
changes the order of the requests and does not add any extra ones.

This series adds a new quirk, USB_QUIRK_STRINGS_BEFORE_CONFIG, which
reads the string descriptors before the configuration descriptors
instead of after them, and enables it for both IDs the controller uses
on its way to Xbox 360 mode: 2563:0575, which it initially enumerates
as, and 045e:028e. 2563:0575 already has
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE from commit f3988e68fc08 ("usb:
quirks: Add ShanWan gamepad to quirk list").

Tested on a CachyOS 7.3.8 kernel with this series applied, using one
controller (ZD-V+ Wired Gaming Controller), which ended up in Xbox 360
mode in 20 out of 20 attempts. On usb-next the series is only
build-tested.

Occasionally, the controller gets stuck in its initial mode (2563:0575)
and has to be re-plugged. This happened in 3 out of 161 attempts during
testing, across different variants of this series that send different
requests. Each time, the controller had sent a corrupted HID report
descriptor, which hid-generic either failed to parse or parsed into a
wrong report layout. A corrupted descriptor also showed up once in an
attempt that worked normally. Where the corruption was visible in the
captures, some bytes were replaced by a copy of the preceding byte,
which suggests a bug in the controller itself.

Ishaan, this also changes the quirks for your dongle (2563:0575). Could
you please check that it still works with my changes?

I used Claude to analyze the captures and to write the code and the test
kernels. Parts of this cover letter are Claude's suggestions that I
adjusted; the rest of it and the commit messages are my own, based on
Claude's points and objections. I have reviewed everything and tested it
on the hardware myself.

Tomáš Procházka (2):
  USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
  USB: quirks: read strings first for ShanWan pads and Xbox 360 clones

 .../admin-guide/kernel-parameters.txt         |  4 ++++
 drivers/usb/core/hub.c                        | 20 ++++++++++++++-----
 drivers/usb/core/quirks.c                     | 11 +++++++++-
 include/linux/usb/quirks.h                    |  7 +++++++
 4 files changed, 36 insertions(+), 6 deletions(-)


base-commit: 07c25043b233834ee0c407f41875161f4fea1bb6
-- 
2.56.1

