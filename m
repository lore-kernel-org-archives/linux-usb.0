Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013807;
	b=EBbAQPI0ELlibMXKgnvpEIeM+Vd7/TWz595bC9eK6XILi09jY+7OLr/dmlJSCB3pK3oA
	 2jEMDpUwobLhTUzQ0H22Evnr98sJ+T8NsP9XJhUKxPPt1hRGoBomU/nCIHoRpRNF12zFc
	 kQud9DvrlwqCkTdAXyxNAkSL704nWh6YSEg0Asf19e+HMx2C3WPYFT4d0188Ff4aSgQbP
	 5aIAbyuUwKLRZe/y6man6s/IccW20B4eRp+7eES42RV5kL8eW1r4ZaFslRnFYx+yUWISM
	 MgYJEFchonwAWOn7ocvRmithoN5yLLypQDfvT3sNXoaIkscYiIkQhLWxkQzofegnJaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eXUUXTD5xZHpKQvJNL4nHPRzVb16q9ulb5ySZynrQOo=;
	b=Ft14CWtBqZuUFpvt14HvJCzzbTMKJ8EV2H9ztZrC4m5P9W1s/akOA1jmDSSt5dVtF8sl
	 VWguHePEFwXON8N+N23mFuNY9wim2xUK2Maqok7+7W6hMPWGHLAFE6QENGK/nPgj9I9gm
	 v449ytjySVQldYo2NBVxP5Dm6Ygi1CvfqVLRDe1b9NsAuUCKSVhP2w/c9Mbioxba7S5N1
	 +T3DM2/VbAuJTOa4QzjG66l2+3OHvQvKl+663epQAFCRMJ6inMFfPRNr2l4Wtlu3/CUZx
	 KsbjwAqjX9xC9JebZCmpF2TmtHGBbxOKv3t6d6ieVqNWrPnMDkB76NfvHWV28nw9g1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Yjky9J;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1508E606A33F
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 04:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1508E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Yjky9J
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso13525394eec.1
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 20:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013805; x=1796618605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXUUXTD5xZHpKQvJNL4nHPRzVb16q9ulb5ySZynrQOo=;
        b=s3Yjky9JDiRcIJdlTNM8scTPG6XTVwxGYL/P4uM0s5LMR1pdr/td+CzS4RKNK9+rw7
         QzA2vO1bAGQRnb9wSvjRhe6EO6WNyZErShPQYoi88275vkM7/3AVuT/ThOs35ahT8Q9l
         ipX8QpXvjO9j0duJn533DB+oJPjupMf+yDWLBiJYJMsuhX4bD5lj8TETOg8+ovouWWiX
         eGzfspG0LteeQtQPwivvl6io//VQPrhouSFrRDb5ND2iP5nc/2IBGb1Dqn3zyBRRQcuO
         fqo78SvbEQhC4+qw75YmUZLDgPZOHgmE3KnNgj7vLntyTSkI7kx3FxBvhfHDx5MY8wH/
         9hOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013805; x=1796618605;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eXUUXTD5xZHpKQvJNL4nHPRzVb16q9ulb5ySZynrQOo=;
        b=ldD4SsuqqSQUToPxlCutzY6O9XJychRFrpQfX9eGYFoMwHgxFgYXjgS81jfFdjam1y
         JNCiGfrkR0dTJbCa0zv3aK7F7OZ2d10n4GKcvvT6tU+HVOQq/2UfmoAfhgGMaD3stRwq
         03zmYCDQgi1+ItP80MTEXsu1VTarQoHBtJmnkyHD95ylnM2GlbPZFXKmmYKyDYXQi80N
         8gCvv1lnEpHG1kF4RWcEsfn1ZOD7Wz0ICsYaVPdsxnDeAaQ16zwjtVl0MOidm8SFbLFj
         zmFoFuWVJUWb9RUZNls+2m8C53xfFzmL0iyQhqmMuc5e4QMccWh5qjEC4zgmDs45oflW
         sHtw==
X-Gm-Message-State: APuU4Z83UpzO9aP4zWysBTZ6X6xRAWN9SuZ5AC2W5RTOW19cqO6G3TxN
	4Vo2uV0zOm9gwKHrHRyQpnNpJ4xZV3/XV2Rp1NH0ta71UOKLws2MiIWs
X-Gm-Gg: AZFdTZenbb1nZEuHVQsK8FnSuMMLAj6vugTAzILm84ijFbutV2vYHd0yLZW6Gg4Kdou
	2KIL3TEPYhi4jRhFLeID118H5VlQzD7Hb31qQst7bFrKdoEay95WJR4w3GpWenLHFlbgj7SC9Ig
	Z7uNPPoQbkq0PvGez6XenxArkS0C6bzcMo0hATzuulTNT0zB2hrYa4C7I2Poz2GRqvBPuzxJglt
	xGZV7NNkOijQZU9Qt5p0pDROVsiVDP/CgG45jY1JzG8SFQ64qLkSYncetKWIehXQ7Fy6eNcycvM
	xy5fSB+h8IaKOcMR4VCrq7n/euRJb5glUblwgAyrdy4gmJ6OLHJYdEoWwr+XA9+ONnuZj6sIqss
	kWLNg05xcl3+mXYvokhda8Ze7cMnvZ5AYWqSBzHRgV2tXdH48nqEaFUMYzVuq8vfcFznsEbsm7L
	HQZxAJvIhJaknHxzx7cRIl2OJErJLTKyGOibdXtnk0679GvjmmSoGBcpjU0tGmd8vcmELTAAFuL
	tr7yywTTeBg5lQ2pxXwNf1Qa7P/N0LETgAtvp+IngbTnd/atOltX1afe+in9lmwZ33Bajvsjyeh
	U3fKskcPcyklKLf+Mm2Wz6gSlcaDyJQ6nxqa+zrj0tEt1OcMeVkcrv8i2nL1/N/7KC6mG4Lmr3L
	PTcaagYeUNKE6GpYofwCw
X-Received: by 2002:a05:7300:c7c4:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-3856c4b839cmr30414117eec.3.1796013805057;
        Sun, 29 Nov 2026 20:43:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm90055505eec.13.2026.11.29.20.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:43:24 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F
Date: Mon, 30 Nov 2026 04:42:45 +0000
Message-ID: <20261130044249.178335-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The WCH CH347F (1a86:55de) presents its two UARTs as CDC ACM
interfaces whose descriptors advertise only line coding
(bmCapabilities 0x02), yet it carries out SEND_BREAK: on (0xffff)
then off (0) drives a BREAK on the UART. Since 66aad7d8d3ec ("usb:
cdc-acm: return correct error code on unsupported break"), cdc-acm
refuses TIOCSBRK on such a device with -EOPNOTSUPP, so
tcsendbreak() fails.

The CH343 had the same trouble and got MISSING_CAP_BRK in
14ae24cba291 ("usb: cdc-acm: Restore CAP_BRK functionnality to
CH343"). Give the CH347F the same quirk. Match its control
interfaces by class: its interface 4 is vendor-specific (SPI, I2C,
JTAG), and a plain USB_DEVICE() entry has cdc-acm probe it and fail.

Tested on a CH347F EVT board, each UART wired to a CH583 whose
serial bootloader is entered by a BREAK: without the quirk
tcsendbreak() fails with -EOPNOTSUPP on both ttyACMs; with it the
BREAK reaches the CH583 every time on either UART, and the
bootloader's test suite passes on each, 61 of 61.

Fixes: 66aad7d8d3ec ("usb: cdc-acm: return correct error code on unsupported break")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 4a0c7806f..665cfc645 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2074,6 +2074,9 @@ static const struct usb_device_id acm_ids[] = {
 
 	/* CH343 supports CAP_BRK, but doesn't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	/* CH347F likewise; not its vendor interface */
+	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
+	  .driver_info = MISSING_CAP_BRK, },
 
 	/*
 	 * Lenovo Yoga Book 9 14IAH10 (83KJ) — INGENIC 17EF:6161 touchscreen
-- 
2.47.3

