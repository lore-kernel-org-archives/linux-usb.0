Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428999;
	b=r8/l/EITU5AeIAzfZSlpI91B8Pv4gp4k7NKoFU/sUd1OpEURCoDVZ2tQOFAVEeQN8iJs
	 OAL2mzfzHzNCfAEv68b8/2oziAt/fTYXj7qUbjI0ncKMrK8GJm+2tGfsPGdDAhldBTeWZ
	 P39jnDjj8iluXxuTfCd4buxvQ21v9pw6qm4QOJYjy824dTG7A6m+Is/04LwglQ0tfWqYJ
	 2TTqgDnxf/DNOQm3wVCeuNlg2GhkICGQS6ggYjdAy9OmqGbREMd7iKg1WOuqwcciAA9aJ
	 4SrGiOx3mfhNvhLOv3WLJSlny5H7COy7vJJXeFuPrCGZM6Xg8nCrbgeG6gUXVqIdY0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428999;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x0RvFCzSxCp7/ZEPI3tXVkOupzsMRLtzMueomQn7vwo=;
	b=vULUmoZyb0Alq8xzNGleCIjS8KohIK7XXRCIsfw680Tv1JTux3J3r8wyWIii5U94iber
	 zldEO9VBMJ+oR7VawRTNuyPMScUqUoMvDBRX3SFZbQDjQy35vu67+qRzotkdrd3W0xFl/
	 dMtBjF9bWqGZuVjuu69UscZ51sETZZaavS9ax7/SaiI1YEzN811aBxS7CzPBZIfEVwWWi
	 uPyacgKwHnQE7XPv3yQpoAUTEMqzP2C69sZPv4JUJ28xjQ7XgZHPIgf6uwd4TSYITEGEj
	 BmDRPWOoFx20qkjLujMKtUb3yPiW1tCdlQ69tgKtsoApg+zDQYooNep19644QHM048w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=l6atayu4xjbptbkw6nacfrnbs4.protonmail2 header.b=diEIsUSA;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92B2606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 13:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92B2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=l6atayu4xjbptbkw6nacfrnbs4.protonmail2 header.b=diEIsUSA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=l6atayu4xjbptbkw6nacfrnbs4.protonmail2; t=1797428996;
	x=1797688196; bh=x0RvFCzSxCp7/ZEPI3tXVkOupzsMRLtzMueomQn7vwo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=diEIsUSAW/24CdPV6WmGxNBfPW34AiP7pyTvdfPxhKcACyld3/p5rKQBR0KA3cP04
	 HntB3vtkbV9sVIEJpIzG92eILMDP9XVFn+wOHzeZUPlOljjk8JfEl2URLCQ7XnTMF+
	 wz+SnszL8g7CWxwoWESt1UqVT7lpJczFSw86uvQgAvJDEgqQ940VYTisIaetS3Cpda
	 U13Sx2+BoIWzT40lU4WKekfETJfxU2s2cI+Huboimw8MGKJy3mhUSD2vBdDwxEcmE5
	 X3EkSFx4eSSFFtGBwwj5kp5KqC1tuB6r1amlcjcaXJckWuKGQXbKAifa3l8Ps6IFS8
	 8rBl0Zf4P7owA==
Date: Wed, 16 Dec 2026 13:49:51 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Bastien Nocera <hadess@hadess.net>, Alan Stern <stern@rowland.harvard.edu>, Benjamin Tissoires <bentiss@kernel.org>
Subject: [PATCH] USB: core: Drop wireless status interface ref when work is pending
Message-ID: <WTKHedupn2XvH39cPMqkyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEKFbgDFZFdAFFPQ=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 85b28640a89fa9aa9436c5701477a67433b4d40f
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

usb_set_wireless_status() takes an interface reference for each status
change, but schedule_work() can decline to queue another instance when
the status update work is already pending. In that case, the pending
work drops only its own reference and the new one leaks.

Drop the newly acquired reference when schedule_work() returns false.
The status field is still updated for the pending worker to observe.

An x86_64 QEMU KUnit test forced the no-new-work result and measured
the interface reference count. It remained at two before this change
and returned to one after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0a4db185f078 ("USB: core: Add API to change the wireless_status")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/usb/core/message.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
index a738d03c23eacc3db06e4a00a08fe306a8b191a1..4a96a1e17905b838453ee535a49=
b43593ad40e06 100644
--- a/drivers/usb/core/message.c
+++ b/drivers/usb/core/message.c
@@ -2008,7 +2008,8 @@ int usb_set_wireless_status(struct usb_interface *ifa=
ce,
=20
 =09usb_get_intf(iface);
 =09iface->wireless_status =3D status;
-=09schedule_work(&iface->wireless_status_work);
+=09if (!schedule_work(&iface->wireless_status_work))
+=09=09usb_put_intf(iface);
=20
 =09return 0;
 }

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


