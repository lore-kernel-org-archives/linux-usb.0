Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432035;
	b=rpXVNloycwkkdPcCQG04dDL+IgqB95kW+MokfpWC+2I2XtEVPVCy3+iwC7IpYULJZDey
	 K/OmMWsKfZtLgUNVnvfaPvKsSsuaEePEVspY7qpu+XpLLfnatObquMr96ANDL3UDdKvqf
	 vSbBHSDUCZHOWT/j5SdJt21C4JO8pIhU3Thjz+6fGZRD1BA5cFYSSnXdZwDBCVhxrhd/B
	 nad65+ZdRM7OtLfviDF4so9ltnn0SlgK9O1dB31XCivOkKFmldkceHF7OYqBrUsRmsDYi
	 W1tEP3uxfq3dRiwIbSSFu08WglP/BemuvGXZhRq2YGQu4NE+PFi9Fv07OVsSi5HI9HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/Kxg2nf2+BtU37kTTYXEuJbhEHQyCPe5JelOCO3NEQE=;
	b=ojkj19kz5vHUXriiymF3jQmJpau3WzzhymJMpBF8wlJT3VF5Yv/o36b4Z8mC93TjL4js
	 BZq531aoymm+gZwynyL52jByD22sCZWQpn1l6Cj1o4qhtr33VS6TuAhCg+MbLrIhpY0/S
	 ihxhpQSVzQHNDk0lVcHv6paz7ARhVKPMNN/z5t8R1JWqqbtQjYZjLrq8sqtfeXA9eDdFH
	 dU/hXzhlsbGBndwLJ8TATHcpiXROAXNFwaaitL3wFwGuPqtTgxnrOBEOucDKktm8uRhVy
	 ifa861vLIhBuxQcs95/XgWtkq4Ar0b/lkRyvdHCvmRiPiUv9UiInXxOgiQ9+abJd5/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b="oaMxn/Si";
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4828606A682;
	Mon, 28 Dec 2026 04:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4828606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=oaMxn/Si
Received: from email.seznam.cz
	by smtpc-mxd-559b9bf58c-vq56s
	(smtpc-mxd-559b9bf58c-vq56s [2a02:598:128:8a00::1000:a13])
	id 54c88e4ae4bebc1a52dfbe17;
	Mon, 28 Dec 2026 05:26:33 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798431993; bh=/Kxg2nf2+BtU37kTTYXEuJbhEHQyCPe5JelOCO3NEQE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=oaMxn/SirSLKa41N/Qq2k7X1me19TuYqURI/NbV+rVLwkpJUcKIkiFgcBsRTlKh1J
	 AikXMP9sBygBc5PzKutJwbT7K76qJDbjzyEa/5GWqvBqD8yFjXz+ifN0S/fzpeYpl0
	 rmUD3M7+i/OL/ReQKgU0TUyNA2mJ6khMei5CpOB1GyBxHU5T3xpMMHRJvoJuhN14Pr
	 m7GvrgIFu0DtcEiWtIdnAeB9C6Y7GpuwCR3vaP0Sm+wCzt9RqvnGjtgqTYFcxdSTYL
	 EnaT3PDXyHVJhIJh0YLGM1FNRoCEqVyvHjC2RQiKuLiDTAHJwC2muOfrQVSNwMC2cR
	 JYwGumeaNzo/Q==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-5dfd47847-ckfw6 (szn-email-smtpd/2.1.9) with ESMTPSA
	id 57e60baa-cb64-4d29-8fc5-5191121f183e;
	Mon, 28 Dec 2026 05:26:19 +0100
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
Subject: [PATCH v2 0/2] USB: re-read descriptors before SET_CONFIGURATION for ShanWan pads
Date: Mon, 28 Dec 2026 05:25:56 +0100
Message-ID: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.98.0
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
kind of controller, and decide which one to switch to based on how the
host enumerates them. On Linux, the controller currently ends up in
Android mode (2563:0526, no rumble), while on Windows 11 it ends up in
Xbox 360 mode (045e:028e, rumble works).

In my testing, the difference that matters is what the host reads last
before SET_CONFIGURATION: Linux reads the string descriptors last, and
if a string descriptor is the last thing read, the controller falls back
to Android mode. This is what Windows 11 sent to the pad in 045e:028e
mode in my QEMU captures (string 0xEE only on the first plug):

  GET_DESCRIPTOR device         64
  GET_DESCRIPTOR device         18
  GET_DESCRIPTOR config        255
  GET_DESCRIPTOR string 0xee    18
  GET_DESCRIPTOR string 0      255
  GET_DESCRIPTOR string 2      255
  GET_DESCRIPTOR qualifier      10
  GET_DESCRIPTOR device         18
  GET_DESCRIPTOR config          9
  GET_DESCRIPTOR config         48
  GET_STATUS                     2
  SET_CONFIGURATION

The 2563:0575 stage could not be captured this way, because the host
enumerates the pad before passing it to the VM.

I have only captured this with one device at full speed, and Michal
mentioned that Windows asks for 255 bytes in the second read [1]. If
someone could check the 9-byte read and the full re-read on another
device or Windows version, I'd appreciate it.

v1 reordered the requests so that the strings were read before the
configuration descriptors. Following Michal's suggestion, v2 instead
does what Windows does: a new quirk, USB_QUIRK_REREAD_DESCRIPTORS,
re-reads the device and configuration descriptors after the strings and
discards the results. It is enabled for both IDs the controller uses on
its way to Xbox 360 mode: 2563:0575, which it initially enumerates as,
and 045e:028e with bcdDevice 1.10.

Tested on a CachyOS 7.3.8 kernel with this series applied, using one
controller (ZD-V+ Wired Gaming Controller), which ended up in Xbox 360
mode in 19 out of 20 attempts. In the remaining one, it got stuck in its
initial mode after sending a corrupted HID report descriptor, the
controller bug described in v1. The controller has no serial number, so
the descriptors_changed() part of patch 1 is not exercised by it. On
usb-next, the series is only build-tested.

Ishaan, this also changes the quirks for your dongle (2563:0575). Could
you please check that it still works with these changes?

Changes in v2:
- Re-read the device and configuration descriptors after the strings,
  like Windows, instead of reading the strings before the configuration
  descriptors (Michal Pecio)
- Rename the quirk to USB_QUIRK_REREAD_DESCRIPTORS
- Also re-read the descriptors in descriptors_changed() after it reads
  the serial number (Sashiko)
- Keep it separate from USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE, see my reply
  to Alan Stern in the v1 thread
- Link to v1: https://lore.kernel.org/linux-usb/20261214011221.850592-1-tomas.prochazka1884@seznam.cz/

I used Claude to analyze the captures and to write the code and the test
kernels. Parts of this cover letter are Claude's suggestions that I
adjusted; the rest of it and the commit messages are my own, based on
Claude's points and objections. I have reviewed everything and tested it
on the hardware myself.

[1] https://lore.kernel.org/linux-usb/20261221112511.3c2bf8bd.michal.pecio@gmail.com/

Tomáš Procházka (2):
  USB: core: add USB_QUIRK_REREAD_DESCRIPTORS
  USB: quirks: re-read descriptors for ShanWan pads and Xbox 360 clones

 .../admin-guide/kernel-parameters.txt         |  3 ++
 drivers/usb/core/hub.c                        | 38 +++++++++++++++++++
 drivers/usb/core/quirks.c                     | 11 +++++-
 include/linux/usb/quirks.h                    |  8 ++++
 4 files changed, 59 insertions(+), 1 deletion(-)


base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.98.0

