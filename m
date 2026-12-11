Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022420;
	b=HhATd/2sP9XKXKWUcDzH+0x/y8L09x7v4Gcl7QTwuNPw6ygyzspeqlF4Rp5SsUsRxZ/b
	 J79KVoJobsasiUp54IVe1OMuWfD1kti+71A/UtyM34bNiEGjfrPMORTw7X7pRN4LsqkHm
	 PUeLPn1YoCqDlvka3yQOZh0dZn/FAfM9oRVWcA7kG1mfq615nvdDzJFY3Tb0l+F4OBd3G
	 1gimDcspJWXTWlW5DkP2ay353Hzu49uj+sSAXcBSqJA8UO0xDYKQW1OMsRBvWNmGKqtBk
	 4vGj4hU02JKXfBs3asXF+bsoPFPpbKNMnojHsT9BlCk5rR48iLLvjMp5UcRWKfW30Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022420;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=USbfopPSScsG7VSMju+weLhLFZ1V0lLWSR9Pn1OBQYo=;
	b=PLn8jkS8MjppIGM7r0WjkWI3PyB9yJlWUEtR8vRqVZ/pF2LQAliLNKNIZUz0NZhZBH60
	 8ITAr0FM8KHMYdXPDsK3wEAfy1V9TA6cjsDfX2vI08UbPrSYYr5O8x055feVSyCPvmUiF
	 G1HJhlK/OG1q7xbEoEhI4Tnj+gtrLiJD6Ugzi2flLEYZAdXYHDdriVEGvOhEleRcgRxW4
	 xBXnnT0qIPqpYC2KDuOWnKqQI1qro5EW82cOVeofd3qgL+rsb3Hg8Wc9it8shcrDWK6QY
	 K5rJ3yWCtFQPfTp2+uViXq1pwNgcbrDlSl+Xeqj4NrYniBiWE1AAQupCWmDZULpZZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gTNWIbMp;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4C8606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 20:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gTNWIbMp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797022417; x=1797281617;
	bh=USbfopPSScsG7VSMju+weLhLFZ1V0lLWSR9Pn1OBQYo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gTNWIbMpQ/CZS7F79chFPl4sbVcBq6klO6Ocyh/4o06/CBJL3Wndx/b6OFctu7jxV
	 Kuk8xAUQKwNKEiWLLX/ypxH9ITmp0fkr5YLFm4EhaTRovHvGNTkyouMmWVh+FUrYXk
	 13uoPsLFw6M95q/ipqqP6ARb+1TtSn1pw9eyXxdnCHWNiFUZ0J7D4fEsCS+9qPTUgO
	 VxGoeszofWogr3m3eiaguMREbbamhZ7l0z3lgY6znqR/FYmKzeuDxGxAiJWV/r+1P3
	 bHBKo+Ih94CipKzT64Mer2Z83/WtUdoDWdtMUDwXBVMGBavtAqWvpGpQSksS9QWkGB
	 QCwI0FpreKf9w==
Date: Fri, 11 Dec 2026 20:43:26 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Cheng Yongkang <teel4res@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 1/4] usbip: check unsigned actual_length bounds in usbip_recv_xbuff()
Message-ID: <179702178326.2144882.7624358141648509609@proton.me>
In-Reply-To: <179702178325.2144882.12541772547559263173@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: c3c7d7de5356dd1f20ce06571cc6b643cbce9762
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

Compare actual_length and transfer_buffer_length against INT_MAX and
against each other as u32 before narrowing to int or returning early on
OUT URBs, and clear urb->actual_length on the error path.

Found and fixed with an AI coding assistant.

Fixes: b348d7dddb6c ("USB: usbip: fix potential out-of-bounds write")
Fixes: f55a3f02ab41 ("usbip: clear actual_length after a failed receive")
---
Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the fix is useful, please take it
over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/usb/usbip/usbip_common.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_com=
mon.c
index 100f8920624b..1e648dbc6d07 100644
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
@@ -891,6 +894,7 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct ur=
b *urb)
 =09return ret;
=20
 error:
+=09urb->actual_length =3D 0;
 =09dev_err(&urb->dev->dev, "recv xbuf, %d\n", ret);
 =09if (ud->side =3D=3D USBIP_STUB || ud->side =3D=3D USBIP_VUDC)
 =09=09usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
--=20
2.43.0


