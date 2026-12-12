Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083236;
	b=H4gaQN0cCK/WFPgtpWc3JOAOfqEFje9JQzloJPycgScFSqQQ1nmvb+9xkHo3J46O/1yd
	 C1yS9LiCVYHAVhT6acJ+1aOYa8kfN9WAWCj/llKQB2NeZPfS7wWaACT6hz6gnX4T3muIJ
	 lF2nLZvsgUtzSOWCkpzL2Q1mzN9nvtJFVXRBm5mGMqNrpAc13D4zIQ/Er57p5UDQA9l2v
	 KCy/57QbYVRnQkDhksmeThuE8Hc+jVdGmvpt7bPqoXekxim4MhDDMshdzOm97PhYm+3oR
	 buHbqIk5psBirS27JotQ4Z7RtNLVUiCxej1vgIPDcoWVf/A7w6IUXzWczD++vY5B0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083236;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=36KpEbWrTyAiSEFifgsuu++Xyg1fTvuWD2HjnxGjaQM=;
	b=nTlQX26RB7TejjLlmiNQ0iUDum7BaE7LMwaeOWuwTLmq32rhS2TkxOVV2FGdI5fr1sgu
	 dAVSbRHAbBXyX9ZGk611muCaNl1y7DL6rVKnroc1ZqLNXlQvx68itNg755LTP++YN6fXO
	 aVluo3EvQwVBDr2JmQ4odCJD1yf3LfjgLGRhiee7junwqnAOligv+TB4+43dJGY0/i4ga
	 AUj5LcVBseVZoeLRH88fc41/GFT9P7CbvxL6DR2fw+0dq8I6hy6uyew0VqKF/jG2oMy4s
	 uDiJW+++17Z3AzP73EgmZrZchU7DWPYZ08uayc2cvr1N5kHP7fkuxmyi5uYnQb18V+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=tAEHB4jp;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0827F606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0827F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=tAEHB4jp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797083234; x=1797342434;
	bh=36KpEbWrTyAiSEFifgsuu++Xyg1fTvuWD2HjnxGjaQM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=tAEHB4jp+gJZkS1M3INBtbGNfoE539gD8JWGRNgMvm3kGJDTQL8lZSplSs0pw6PHb
	 thxvv+xccavJf0jq5Cflw60Ff7qyUZQgHOIY/F2sa34hQvtcv6Ck9Go6XhySPnKkTR
	 i+EpW+zlMpUqhDXDn0ULnVOVTkkit+7Gq19MRVb4fnySwnIuod8Uv3xcuNb409vF9r
	 hBXfT8+kl6bYZNaF1h/4XhZZfwUvSWjTs4RLMHSBxNpJtfqgZGnXjUptVrKkCWzm9n
	 ib8gpfiwQmjAUUJ47Lo9Bpk2wljTHZ22/QAbmhknHip+P1DG9YMB0/MfOQ1ZJiu1L5
	 HdgnBWrvcpNhA==
Date: Sat, 12 Dec 2026 05:36:55 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Karol Kosik <karo9@interia.eu>, Igor Kotrasinski <i.kotrasinsk@samsung.com>, Krzysztof Opasiak <k.opasiak@samsung.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH v2 3/4] usbip: strip URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER on receive
Message-ID: <179705376184.2692759.1152091524370514308@proton.me>
In-Reply-To: <179705376184.2692759.3157093445238577862@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: d8a4ce5fc8a063d9ac39816b30d2dae8fc9beddf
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

Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")
Fixes: b7a937e90c36 ("Staging: usbip: Filtering illegal flags from remote d=
river")
---
Changes in v2:
- Replace Fixes: 8f36b3b4e1b5 with 05a1f28e879e (caught by sashiko-bot).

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
index 2031327b130b..c9647fe6394d 100644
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


