Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100692;
	b=GjJqbQlEF6elmxQerrlMH5JjD7YZUC4O9kSu7KbhKmCOcxtJicM88kO0aaihJkg/apSi
	 0ocGbA0lkPTj1vX9KWxFtG3Q0cl1Cms4bdtDIfLMaCn85y4rOYYIlvZaPhD1vmAkjx1LR
	 J9wx+qp8MJrYFV2umOUOVvwsHbGCLcik2rST4qewYImZrywggXYP5u+MGEkjYptlXYrKx
	 2N515t1c0bWDTH47MCucodRB4KVc4R70dI+HYp3SteJSR5RiTZgSpMZ+NVJ5q2XcazmIR
	 0ldt0W9x7gfpZPNsXlmSgp1iPCZcIsGTHsQ0Gh1jh8PFhLAdGsP2fEVCVc25rsj/kBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100692;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8SLdT0lCY+SsO2T/q2PzQTUJM4rPBEfybysGsa4ntFo=;
	b=1Uctrp88ggRh707Q9oM/PpRJ/vWkCuBzYB//z9/bWd1yFHQ6qwFJy4STXnrvbfU26LTp
	 orG21A2R9pj65jTko52aXgJAGfprUNYXB63BJzxEUgWd0LO2Vf0uYBVshhmzrCscpRzGz
	 JTK1Wfs4eSHkhIFvWr9WGmTvk9EF4tc/gSePTWCL+DJw0VAR+RRUAv3tE0IJbcabpkfL5
	 ca5xDN9yAJ5hPBsts3TuQwvFjdTOTW13cNawqk1LX94KORqXUnZ91WaTjV2+HnJN94JPr
	 r5qW8KjlRDQbLS4XyslIGK0m1L/+FdevZAPEtwfHl7CWENam/d/8FBjPKEmULztofTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=zc7te366zjg2xd56av6lxuy5pu.protonmail2 header.b=AVqMON16;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E667606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E667606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=zc7te366zjg2xd56av6lxuy5pu.protonmail2 header.b=AVqMON16
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=zc7te366zjg2xd56av6lxuy5pu.protonmail2; t=1797100689;
	x=1797359889; bh=8SLdT0lCY+SsO2T/q2PzQTUJM4rPBEfybysGsa4ntFo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=AVqMON16Ochm429IzWp06W9ESRxKfCQP5Mgp5RCSedJgWHDhhozdySDkMun4sfF80
	 Gq4dDtyxWhXfxOpoy0yJWePXpzaLyPTmN6wNDqodm8b0gzbV1BXIsurF27QIarQkwW
	 wEC88akFz02zEyawZjgV1uIVzcwtCKjpk2Rwc4eKDcJBjWIlM8GrizU4gUECh+PuLH
	 jN0vI3Q682CfbFzPWfe/l+GG4bBvuHWMiEontRTOTPKM4iHs/2yFIYzfiVeQzhv0ne
	 I/+r4kmDtS4s7WykuO//0D90BAsIu8wtk34iaF1C8DkIEdCZRzfVSk3sFIh5qpAWI5
	 pr5MYY+U8bPYA==
Date: Sat, 12 Dec 2026 10:27:50 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Suwan Kim <suwan.kim027@gmail.com>, Anirudh Rayabharam <mail@anirudhrb.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 2/4] usbip: stub_rx: do not read priv->num_urbs after the last submit
Message-ID: <179707125195.2941208.2901291123812032930@proton.me>
In-Reply-To: <179707125195.2941208.7396187423049414477@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 42e2fee5010384cd9ef2a7bf659820cbe22b7771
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

The submit loop in stub_recv_cmd_submit() checks i < priv->num_urbs
after each usb_submit_urb() or, for the requests handled by
tweak_special_requests(), after calling stub_complete() directly. When
the last URB of the request completes, stub_complete() moves priv to
priv_tx and wakes the tx thread, which sends RET_SUBMIT and frees priv.
The loop condition is then evaluated once more on the freed priv. For
tweaked requests the completion runs synchronously in the rx thread, so
only the tx thread has to run first. If the stale value is larger than
the index, the loop goes on with priv->urbs[] of the freed object.

The usbip client controls when this happens, since it chooses the
requests.

num_urbs is already a local variable with the same value, so use it.

Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub driv=
er")
---
Testing: live KASAN/UBSAN kernel at c7e6e95444f8, usbip between two
KVM guests. The test sends 500 CLEAR_FEATURE(ENDPOINT_HALT) requests
with stub_tx at SCHED_FIFO on the same vCPU as stub_rx, then 2,000
more across vCPUs under SCHED_OTHER; plain testusb control and queued
unlink runs also exercise the same path without scheduler tuning.

Unpatched (7.4.0-rc6-00544-gc7e6e95444f8) server dmesg:
  BUG: KASAN: slab-use-after-free in stub_rx_loop+0x2539/0x2fe0 [usbip_host=
]
  Read of size 4 at addr ffff88800a256830 by task stub_rx/113
  Allocated by task 113: ... stub_rx_loop+0x6d2/0x2fe0 [usbip_host]
  Freed by task 114: ... (stub_tx)
  (also hit unassisted during testusb: BUG: KASAN: slab-use-after-free in s=
tub_rx_loop+0x2539/0x2fe0 [usbip_host])

Patched (7.4.0-rc6-00548-gfa7760d03e5f):
  patch2_clear_halt summary: target=3D500 completed=3D500
  patch2_clear_halt summary: target=3D2000 completed=3D2000
  (18/18 testusb runs rc=3D0; 0 KASAN/UBSAN reports in dmesg)

No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The change was prepared with an AI
coding assistant.

 drivers/usb/usbip/stub_rx.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index 377c2f83677c..d2981f17d838 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -624,8 +624,12 @@ static void stub_recv_cmd_submit(struct stub_device *s=
dev,
 =09if (usbip_recv_iso(ud, priv->urbs[0]) < 0)
 =09=09return;
=20
-=09/* urb is now ready to submit */
-=09for (i =3D 0; i < priv->num_urbs; i++) {
+=09/*
+=09 * urb is now ready to submit. Once the last URB has completed,
+=09 * stub_complete() and the tx thread may free priv, so do not read
+=09 * priv->num_urbs here.
+=09 */
+=09for (i =3D 0; i < num_urbs; i++) {
 =09=09if (!is_tweaked) {
 =09=09=09ret =3D usb_submit_urb(priv->urbs[i], GFP_KERNEL);
=20

