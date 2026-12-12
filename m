Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083214;
	b=rHy0fIYDmoZ1suTdnkssvOY8R36jZcMfnz9MaFv+P+B+pyK9viWoq8FW/RBOpw+REl9p
	 bfqTsEUk69wk0izDKeTYb09+XJaNVGe47enbVcTy2HlWIF9V03MgQHJ10Wk45GqJR+URq
	 JhwOvz+OTyFxHMdA7cVgjuVReKVlGaMmV5CkwR9z0FyWCPTVMtM6MKfZioDycqY5cyPoS
	 yN9c+pXmgTUUoI1nN4TsXYq3+m2Qa77XVG4rIFrzn+bthUjRNBJtAcqN9ELsXtlYbAShO
	 PNzywUbbuOHXL2n8UVJl9rV7IyX5xn0BJMlOMuG+7BM0ynLyjVsPgJSMFSsc39Xuqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083214;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/YhHXJYJbprWnVC6Fly6ryRMSDWBbJjtYWzrtMwhUSo=;
	b=HOCwlU/TxsexNuJnAzrCmvOURM0doC0RPWWnAxcuMeJg3aIFgHFIxSj0Nf071qRRu7ay
	 xT5+D6b/dL5bgRrvoTiHa1LjMK3j8OxcCcLg6eJHg8xkgIAFNRz+rDB9famgbyQSMrV/W
	 IHq+1rqy8pp9FMGCnOjGogYAUjMQ83Xp3dG9szmO6IRetpJHgH+nLwgxs5rGKvv9pw0/p
	 TPcGOuhX9vHolXMfN3imbKvhO0W/AAQOf/1EXUMEAsoYG4QTcD1Oi11ZP12nfXg40Poe8
	 dKQyEh5r93xCQMR4eJPKKTYnvtNfz3Rdf5cmj5BFyzHxbvw0JAOzMeq6dMldCB9AnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F4F606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ywt73d5ilvh6hg25n2tvv2oe5m.protonmail2; t=1797083211;
	x=1797342411; bh=/YhHXJYJbprWnVC6Fly6ryRMSDWBbJjtYWzrtMwhUSo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z9rRVo2FmxB6mjvfsEaRRBZsONHJx7bKau4nEOGzrsN6g1MYMzw8RCdOcqvtMuFO3
	 eos1HwU1ORRKhiW2LZ+EqGJCaCqoZRc/VwVSlb/oV6GNv+9HzPHyJ4KMGaMM1/N30E
	 m1WOOYPJefMAHjjMOXxP8dBxHVctDwk3ort+n6W3XOv9OSTPdG9PQk6k3QrQXythmb
	 9X/hKt0gfouIVzOWjjJ3azu1sW2XM69a0fRpW/lPx9tNXYSgpjA9Mfm2DEXyhF/X7l
	 NF7LccT+SywZlDutiVjka8wuEkVwlAJzyqKRSZx50l6dYw/s+AiO9bGI/H7g0uXpv+
	 KE29YX2UyVZHw==
Date: Sat, 12 Dec 2026 05:36:27 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Karol Kosik <karo9@interia.eu>, Igor Kotrasinski <i.kotrasinsk@samsung.com>, Krzysztof Opasiak <k.opasiak@samsung.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH v2 1/4] usbip: check unsigned actual_length bounds in usbip_recv_xbuff()
Message-ID: <179705376184.2692759.13853311659728962796@proton.me>
In-Reply-To: <179705376184.2692759.3157093445238577862@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 1804102bf43bae6c3454c146e1ea373448ada944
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

struct urb stores transfer_buffer_length and actual_length as u32,
while usbip_recv_xbuff() copies them into a signed int before checking
bounds.

When a USB/IP server replies to an IN URB with status 0 and a negative
32-bit wire actual_length (such as -1, unpacked as 0xffffffffU), size
becomes negative and !(size > 0) returns 0 before comparing against
transfer_buffer_length. Because usbip_recv_xbuff() returns 0,
vhci_recv_ret_submit() skips its error path and hands back a completed
URB with status 0 and actual_length >=3D 2 GiB on a small buffer. On OUT
completions, usb_pipeout() also returns 0 before any actual_length
check.

In addition, the error path calls dev_err(&urb->dev->dev, ...), which
computes a non-NULL invalid pointer and crashes in __dev_printk() when
called from USBIP_VUDC because alloc_urb_from_cmd() leaves urb->dev as
NULL.

Compare actual_length and transfer_buffer_length against INT_MAX and
against each other as u32 before narrowing to int or returning early on
OUT URBs, clear urb->actual_length on the error path, and guard
&urb->dev->dev against a NULL urb->dev.

Found and fixed with an AI coding assistant.

Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")
Fixes: c7af4c221878 ("usbip: vudc: Make usbip_common vudc-aware")
Fixes: b348d7dddb6c ("USB: usbip: fix potential out-of-bounds write")
---
Changes in v2:
- Guard dev_err() against urb->dev =3D=3D NULL on USBIP_VUDC.
- Replace Fixes: f55a3f02ab41 with 05a1f28e879e and add c7af4c221878.

Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the fix is useful, please take it
over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/usb/usbip/usbip_common.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_com=
mon.c
index 100f8920624b..3a62c8dc5caa 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -840,8 +840,15 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct u=
rb *urb)
 =09=09if (usb_pipein(urb->pipe))
 =09=09=09return 0;
=20
+=09=09if (urb->transfer_buffer_length > INT_MAX)
+=09=09=09goto error;
+
 =09=09size =3D urb->transfer_buffer_length;
 =09} else {
+=09=09if (urb->actual_length > urb->transfer_buffer_length ||
+=09=09    urb->actual_length > INT_MAX)
+=09=09=09goto error;
+
 =09=09/* the direction of urb must be IN. */
 =09=09if (usb_pipeout(urb->pipe))
 =09=09=09return 0;
@@ -850,13 +857,9 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct u=
rb *urb)
 =09}
=20
 =09/* no need to recv xbuff */
-=09if (!(size > 0))
+=09if (size =3D=3D 0)
 =09=09return 0;
=20
-=09if (size > urb->transfer_buffer_length)
-=09=09/* should not happen, probably malicious packet */
-=09=09goto error;
-
 =09if (urb->num_sgs) {
 =09=09copy =3D size;
 =09=09for_each_sg(urb->sg, sg, urb->num_sgs, i) {
@@ -891,7 +894,8 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct ur=
b *urb)
 =09return ret;
=20
 error:
-=09dev_err(&urb->dev->dev, "recv xbuf, %d\n", ret);
+=09urb->actual_length =3D 0;
+=09dev_err(urb->dev ? &urb->dev->dev : NULL, "recv xbuf, %d\n", ret);
 =09if (ud->side =3D=3D USBIP_STUB || ud->side =3D=3D USBIP_VUDC)
 =09=09usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
 =09else
--=20
2.43.0


