Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258782;
	b=vHe/1Z/Z1pzNmOKmzhe6cHTlhN2WX077qE9odZvue6xj9uzSwJHpQZNPDbwU1W+WNyTu
	 T3bz3YbrKip/+NCyvMLvUNE7MwrM08ptBD0SqR2k16NqAP9CrV7QMRtPsGHcpifJ72sMb
	 9oMtUVb3J4uz1un9JRblpbs6jsjOqn38fVuHkEmb3X8O7xRUYB/k7wO6ky0stsg/8UCHq
	 5xNtq0D5KD0cbYsFhLuSQDgvNuZwgx0yKr7OlMowdbTPxfsivl+t0pY4a6yo0o7UJui3T
	 QCyZXNh9D85fs5VbD/BoZy88PK+gM8tkNpPaotSlXpKDjgzumqjlTEua9/DWSM8720Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258782;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Ggx+pDlEIzu7KeqLzFYlrkmdLPCouN89Kot34Go4tio=;
	b=EdaC2Ikeln7Jse+ovj1IHdm00vQVGx5O0Df/OL+KJf4p4rJb3TF2hLyR1oYMmjvpAy4d
	 tcn43TVCB/fvfWJj3DXpl9ewLXJOCOVqNJjPxCIpzOApi76RNbvEClmO0SrIUYd4BOwTz
	 abpsgMGIIQ/12EMqEmuJI+mxnvwhM6Jd2jMSwVFsExOg5xLacuFW6MQTW1EZexhk6EKXc
	 vfbKubSDa6+/3LkMN+D1COCjJkVOR/dmGv2W5E4M50f0DgtQ0YBUGllFPydP8z8Ir+MDu
	 MQ1AKzjFpWTSRDLmqnZKlOHBVShE/U9Y7ldFDk93+bmgToDgiSE/ImXibD+G4f3dUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=B66b0ALa;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65473606A32D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65473606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=B66b0ALa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797258781; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Ggx+pDlEIzu7KeqLzFYlrkmdLPCouN89Kot34Go4tio=;
 b=B66b0ALaHlYIdXaqn+4blmFRR/8pcYmC1HvXQHUR/ga2fdmfN2X+Vid/3yO3cV6KHeGNm
 6sMd21ic5jp2zKLEAvW1mnOiJgsIuUZqOAx3r7ZPs/oU+87p0sr6HBcShf+TRc+T4m0bhGZ
 bg48Htu5r4W43pWSqVc6x1gKwEi4Tq6YSb4rn4OipMs9Tsgpv0YqwDwhGKVTpkMO6O6eNtf
 6KyxyBHVE5FF9LLUr5W2p3ZpdfLHC2wpBTt/fIERaTiCsZAoDsnTVkcs8T/4j3cPkgb8ioN
 xPU3te0d4jpUOESfaJ46OEWJxOfhDQ72ZWRIRTU3LFtt07qU0SF5vBA3zB5Q==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd76n-AIkwcC8kKs4-TNsF;
	Mon, 14 Dec 2026 14:32:57 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.1.y 0/3] usb: usbip: ISO receive fixes
Date: Mon, 14 Dec 2026 23:32:29 +0900
Message-ID: <20261214143232.521-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sEogLJwevu
X-smtpcorp-track: INaHwBM3klJE._qx4XIb6lVwg._ELWNQZB_J0

This is the 6.1.y part of the backports Greg asked for in the thread at
https://lore.kernel.org/stable/20261214115758.1020-1-contact@marulee.dev/
It is based on v6.1.195.

  1897852293fa usb: usbip: fix integer overflow in usbip_recv_iso()
  591c1d972d8f usb: usbip: validate iso frame actual_length in usbip_recv_iso()
  74a2287209a8 usb: usbip: fix OOB read/write in usbip_pad_iso()

All three apply with git am without changes. I only added the
"commit ... upstream." line.

Build: x86_64 defconfig with usbip-core, vhci-hcd, usbip-host and
usbip-vudc as modules, gcc 13.3, W=1. There is no warning in
drivers/usb/usbip.

Run: the VHCI side in an x86_64 QEMU guest with KASAN and lockdep,
against a scripted USB/IP peer, using usbfs ISO URBs.

  v6.1.195 as released
    - six kinds of valid ISO IN and OUT replies complete
    - a reply that places the last frame 64 bytes past the 4096-byte
      buffer gives a KASAN slab-out-of-bounds write of 512 bytes in
      usbip_pad_iso()
    - a reply with two frame lengths of 0x80000000 gives a KASAN
      slab-out-of-bounds read in usbip_pad_iso() and then an oops in
      memmove()

  v6.1.195 with this series
    - the same valid replies complete, also after the malformed ones
    - the first malformed reply is refused with "pad_iso: bad dst
      off=4160 len=512 bufsz=4096"
    - the second is refused with "recv iso: frame actual_length
      2147483648 exceeds buffer 4096" and the URB completes with
      -EPROTO
    - no KASAN or lockdep report

Not tested: the stub and vudc receive paths at run time, and real ISO
devices. The size overflow fixed by the first patch was not exercised
either; the VHCI side cannot reach it in this tree because
2ab833a16a82 already bounds the packet count there.

Anthropic Claude (an AI assistant) prepared the cherry-picks and ran
the builds and the QEMU guest. The test peer and the logs are
available on request.

Kelvin Mbogo (3):
  usb: usbip: fix integer overflow in usbip_recv_iso()
  usb: usbip: validate iso frame actual_length in usbip_recv_iso()
  usb: usbip: fix OOB read/write in usbip_pad_iso()

 drivers/usb/usbip/usbip_common.c | 71 ++++++++++++++++++++++++++++----
 1 file changed, 63 insertions(+), 8 deletions(-)
