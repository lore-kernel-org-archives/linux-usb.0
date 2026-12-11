Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022444;
	b=F+f9SN2i7DsYeI2FeFlRBLbTjLHgjwkJvsa6/3LfZP9ngMv9hnDvW7EVTIjmbqlZgjFy
	 8rAohtfgNbeDtN5IrdfRrbWBU5fE6a02/RHRIiqGSmPIt+q30kEOsH9QFgxCoNq0RzkAS
	 1uGD7dWFt0XKQsF1+KsvZsg6OE/B5Bq6d38nOyislTZKIQaZMvwveZFHmujiv2sBrAF/u
	 lYDrJTqvF4LUWnLQcMfnK+veyMGrSRS5DnBXWC8V/kBuYe9U4t1olWqqcqOxLy+qYBeEt
	 QCUi/EucgavOvK3LvlPjG88byUGspkaU4UN5QDHJNJQVlN87/EdkHfNOwBS5otW0zxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022444;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wF6ad16jf32uE8SrjjPhPl9dyjL1/QP681YMjFG4YEQ=;
	b=ahV7lV/R9s2sHaWVLkIgTreK/9luE7cFDpYQXXdUlrxkUFkoaRN4icPSbNSC0CYj/jOx
	 6qqxdQQAtuVqi5AzHI/1825UP+3qf4XPB3v3sAQquHvqh85/M4B8ufXwl/1+mEZZ4ppSl
	 5/IPE28AP8cjHywh2Ug+kMUzoIjN6okqjIjNKiGHcc+2MFg1jMlKhJrBcs8Q5EgZc9IpT
	 djJAV4C09wuy706V4/pJYRece39cCxwm7Lj5wC74QmaL3EL6wZC6bpLyMGTRT1akRQlHj
	 glssXkxJFSdoqYXD8AMhC3v5qtrWa2DZSdq3aiIHP1T3yui5RvWtdWDUg0bsjRBUK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Dv9jvr+n;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27831606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 20:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27831606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Dv9jvr+n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797022441; x=1797281641;
	bh=wF6ad16jf32uE8SrjjPhPl9dyjL1/QP681YMjFG4YEQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Dv9jvr+nAtU/0VkKnvgG6qxdqZ9mNi8cNU8CCDgY+SjSxwLNt44+o9ldqulnwVdzs
	 sec19KZnTKayS1b7jDmbZV+JmLwG8LNvfEhXrXeEcnnXd76jHZEzM7c2tcEaCP5Cn/
	 2aWVsGHEpoa69utOEq+kpNnTixY6JRwYpmPhmZGSYp3kUv8svhYWsNlEWOt/9XES0s
	 6zSzKVyjPtEyHtKwMRsCUFbU5JVAYy/TZ92kbpa1e57PZPFTgQNgL6ggdGlMscHUA4
	 uFSVffKTGsm6LDbuiPZus08cxY6s7xVjHxof3Ky/pw+DFwvmaDOyMFZW/R19Kl4/da
	 hSBsvv/mvEERQ==
Date: Fri, 11 Dec 2026 20:43:54 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Cheng Yongkang <teel4res@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 3/4] usbip: strip URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER on receive
Message-ID: <179702178326.2144882.2991073342265574680@proton.me>
In-Reply-To: <179702178325.2144882.12541772547559263173@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 153004f933db090e0e1c47014a68294ca99ae21b
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

usbip_pack_cmd_submit() translates every USBIP_URB_* bit of a received
CMD_SUBMIT into the matching URB_* flag, and masking_bogus_flags() in
stub_rx.c keeps URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER.

vhci_hcd strips URB_NO_TRANSFER_DMA_MAP before sending, but a peer that
crafts the PDU directly can set USBIP_URB_NO_TRANSFER_DMA_MAP. The stub
and vudc drivers allocate their own transfer buffers and leave
urb->transfer_dma at 0, so honouring URB_NO_TRANSFER_DMA_MAP causes
usb_hcd_map_urb_for_dma() to skip DMA mapping and lets the host
controller transfer to or from bus address 0. Honouring URB_FREE_BUFFER
on the non-SG fallback path in stub_rx.c makes urb_destroy() kfree() a
page owned by priv->sgl.

Strip both flags when unpacking CMD_SUBMIT and remove them from the
stub_rx allowed mask.

Found and fixed with an AI coding assistant.

Fixes: b7a937e90c36 ("Staging: usbip: Filtering illegal flags from remote d=
river")
Fixes: 8f36b3b4e1b5 ("usbip: add USBIP_URB_* URB transfer flags")
---
Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the fix is useful, please take it
over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/usb/usbip/stub_rx.c      | 9 ++++++---
 drivers/usb/usbip/usbip_common.c | 9 ++++++++-
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index 1e9ae578810d..c3f8baede516 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -428,9 +428,12 @@ static void masking_bogus_flags(struct urb *urb)
 =09=09is_out =3D usb_endpoint_dir_out(&ep->desc);
 =09}
=20
-=09/* enforce simple/standard policy */
-=09allowed =3D (URB_NO_TRANSFER_DMA_MAP | URB_NO_INTERRUPT |
-=09=09   URB_DIR_MASK | URB_FREE_BUFFER);
+=09/*
+=09 * Enforce simple/standard policy; the buffer is allocated and mapped
+=09 * locally, so never accept URB_NO_TRANSFER_DMA_MAP or URB_FREE_BUFFER
+=09 * from the wire.
+=09 */
+=09allowed =3D (URB_NO_INTERRUPT | URB_DIR_MASK);
 =09switch (xfertype) {
 =09case USB_ENDPOINT_XFER_BULK:
 =09=09if (is_out)
diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_com=
mon.c
index e6ea53c6e419..7c2ce63a252a 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -447,7 +447,14 @@ static void usbip_pack_cmd_submit(struct usbip_header =
*pdu, struct urb *urb,
 =09=09spdu->number_of_packets=09=09=3D urb->number_of_packets;
 =09=09spdu->interval=09=09=09=3D urb->interval;
 =09} else  {
-=09=09urb->transfer_flags         =3D usbip_to_urb(spdu->transfer_flags);
+=09=09/*
+=09=09 * URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER describe how the
+=09=09 * local submitter manages its own buffer and must never come
+=09=09 * from the wire.
+=09=09 */
+=09=09urb->transfer_flags =3D usbip_to_urb(spdu->transfer_flags) &
+=09=09=09=09      ~(URB_NO_TRANSFER_DMA_MAP |
+=09=09=09=09=09URB_FREE_BUFFER);
 =09=09urb->transfer_buffer_length =3D spdu->transfer_buffer_length;
 =09=09urb->start_frame            =3D spdu->start_frame;
 =09=09urb->number_of_packets      =3D spdu->number_of_packets;
--=20
2.43.0


