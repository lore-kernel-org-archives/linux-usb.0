Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257474;
	b=dpL8SxpoJ9rEN3+o6xTuixDrp6H9B5Y2ANEil65DE30vJJXe5CMWIQ1tmqAg+g3ZNuVO
	 mWTUg8SIHxkIiWjYbS8r5hibk1InXS7vHPufCekvFKsMhEeXfM3UEI9VcwliMUfZW1Y2Q
	 J/CjVZTR9ztrDFqVT+4FaKi4twjenDC3n5vVZ/ReBBR5UlQufn4gThufK7dLWCLZBYxlq
	 2CNd/ZjPvTZ5Fsza/oKquZ6I2yfltCI+Lqdu1gtbi7CoopqfUuAt0uGy1LOU/rbFOH/hW
	 5DKBpGoN9tcW4IkD7PI2Hg90cuJ7Tp4SKiGR+DhZsM4Hl1J7kSUxbIWBs1Ny3hpyNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257474;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=kWofd8nAQjna8yUjW4fm7L0D1PUHJxIr1iNqvZTPWXI=;
	b=oEl2dKm+zb3vkIs+KwUJwzhxAj1sEE6phuOZxfqHkE2fBf2huZrv9hkaXn7Z6U5uhg+R
	 3loeN1hNQh4WkAZ3UWNUDSBiNsSlJ97MjEeNUmm8piW9A7Pn02t2GbGblnPMx5bpF2cTp
	 INgpbrGlvAzBpPCmb0aMlX07t3iBr4MKVvV3hTElwtFoE9AXGJw9QrLLhGIntRZAgnXiS
	 bZgLoEhfgcgTHrxBrVBWLL2kHQZIDFy0g3qXFtFc7i24pO//wgF/IGJk8yodT90qtv1P4
	 iUwaQeEAxbo/F3ZJRmGy7wH+d3CPxzg7ORWEhJNi9K5U1Ym826u4MiidGNd81IwTz7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=LsVLvV9U;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F4E606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=LsVLvV9U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797257471; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=kWofd8nAQjna8yUjW4fm7L0D1PUHJxIr1iNqvZTPWXI=;
 b=LsVLvV9UWJ+zWfVEsEu+ZXUZ/Ifxky65IY8m5MRldHOF24Vj5U/zUvkk3M4XfX0VdKuK+
 bFP/ySfOVN77B5LnxSgCtzeoooJxoKxxk+UXbfUnjdMvIHcV8cZNRyNE04QWSD7ARZqPF0x
 Q0/mv6kZXvWoOH1tFSLp/n9fuqzxZr1UnErNeJXJhVzwBVMc2w5EPOPGlnsdjziNYT9CP8G
 mg54/N0b8LAQViLXWCETFIyaAUdDgH9ygmJtF59r+tufApiBwy4DsnsZYwqnzfqE14TNgIh
 hfq3F275EmiDwA8UhPO/9QB55aiMkglcQ+24/8Hbs0+MTuOhH32XWg0dr34Q==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd6lZ-FnQW0hPwvgF-Zapx;
	Mon, 14 Dec 2026 14:11:01 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.18.y 0/3] usb: usbip: ISO receive fixes
Date: Mon, 14 Dec 2026 23:10:35 +0900
Message-ID: <20261214141038.1276-1-contact@marulee.dev>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sMbiN4lgxj
X-smtpcorp-track: iBn1SlRgSSIp.obFt1RDn8WOU.tcSLjg8L4Ea

This is the 6.18.y part of the backports Greg asked for in the thread at
https://lore.kernel.org/stable/20261214115758.1020-1-contact@marulee.dev/
It is based on v6.18.68.

  1897852293fa usb: usbip: fix integer overflow in usbip_recv_iso()
  591c1d972d8f usb: usbip: validate iso frame actual_length in usbip_recv_iso()
  74a2287209a8 usb: usbip: fix OOB read/write in usbip_pad_iso()

All three apply with git am without changes. I only added the
"commit ... upstream." line.

Build: x86_64 defconfig with usbip-core, vhci-hcd, usbip-host and
usbip-vudc as modules, gcc 13.3, W=1. The only warning in
drivers/usb/usbip is the format-truncation one in vhci_sysfs.c, which
the series does not touch.

Run: the VHCI side in an x86_64 QEMU guest with KASAN and lockdep,
against a scripted USB/IP peer, using usbfs ISO URBs.

  v6.18.68 as released
    - six kinds of valid ISO IN and OUT replies complete
    - a reply that places the last frame 64 bytes past the 4096-byte
      buffer gives a KASAN slab-out-of-bounds write of 512 bytes in
      usbip_pad_iso()
    - a reply with two frame lengths of 0x80000000 gives a KASAN
      slab-out-of-bounds read in usbip_pad_iso() and then an oops in
      memmove()

  v6.18.68 with this series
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
