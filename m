Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980893;
	b=WHzuwEULsAQJw7wp8faze2hta1FWRcvLdyowz6a1VA8x9FBwXrxY3o7yqYyiq6AUDyN1
	 Bgxh7OLn0soARMEo25spZI9zPozXIrAzQ8nABqYakoEl739l4m3GvaAow4n9vlBxgUAvx
	 UwggfhHlpEcp9tqHZtQlJK+v7iKm+WGgdNmapb2Cf+PpPl2hq2nmsuFDTBmn1yWUtIAyT
	 MzgAITAcEkmZ//jLjjLPbFsY47S8fk7XirCpgnfT8vEQWZtTmxzC9kRJgzrqUfajwcmAq
	 iNZGe/LNZ82kqgk4OYw0pwzs6IKS3j62w6U559ly+OY6fAArd9AdsunrwMxuCxeHoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=U7iSNms9CihngawIUt73gazYSTDLwg2kLAEDZ7omfYA=;
	b=zonjGcobO4V2yURWGNujsp+2zDIvcg45xWs/7SnWFUs9GNpyUxij8R77+ey7Ez4u6T18
	 TblIbaAxBUDKaHnqBAUouSNDAKUEzvqAbFtbsOQwqfiudydjslLHSksKa/dVEgIqA+xIU
	 NmU7kmjmonHMJ/yn8Xll8otEAGErlIYV61rgVgYjEGUuC/ots14R729LZ5HBG8TRbcY6i
	 raVIyCkV3N+ZCcNFHU6NCSdaj87Cp0mGBUeOIyZ7ESINGT2v677s0PePe28jwebwMc84q
	 F73NB7+ZQork7871wB4cEOCznXflFO0Ay2CCrGWQMQGR7tDgMKqV2qbApx1PuwTu36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hdIZRZtW;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D389606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D389606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hdIZRZtW
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so1392276b6e.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 15:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797980891; x=1798585691; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7iSNms9CihngawIUt73gazYSTDLwg2kLAEDZ7omfYA=;
        b=hdIZRZtWkLQPErQ2vy/zvtKLXRHV5U6Vhc8EvlSDMWTeBEMGroL8D2rUfkyQquiXeI
         YLf+tbPX++VngqlpXokQBbW9N2qiGY6IQBeZ0ishQd8NDLsHC6flU4eFmSv1T1gzT+ro
         qARu54AhlYsxpt6hHq5Tkz8Xe8nwmGFDcofK/fvdXASoS8YbjKkn2fqdrjBc6q1++C/V
         OJe5+ZEzXehOLku9E8XvO+zPeJXoDLjFViPbSWFKkaZaDOHdUQ0L3Wb0TXUHZ5ubmhaO
         R21RTSHxbva5usfpNF3zwl53ikS7FvcIWJMrgC2dCab6M8PZDYC0bmQvQj0cgMYZU3QN
         Ysew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980891; x=1798585691;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7iSNms9CihngawIUt73gazYSTDLwg2kLAEDZ7omfYA=;
        b=jMDlRttmMECHucg+BQCbcK1gGPVVh1AM+2PqwpngwBrFqqbcFUBpknnuBZ3yj/KtQm
         2hQcqohdSM3iVacwpioDnh2L1WCeaNkMX0K+PK7JraEYNaweHE4YYlUILeRDSHOB9U2A
         gr92fGvGuQVPDuea4pA5z6KUOozohxOUSzqkl+QRlRnWIuIYcEn3sUuvydw/Phjs3iIa
         fKuEibUHqkxRc9DFzR/BVboFIk7zUW36Uofs9h54VyeyzGCD29yTKxBeOhLiu+9lQPZs
         u8h5kWQctaU2zuJjiXDwULkZwomoFKxdIqNu/URLIQlazgDNnWdXW3qlx69OsU4uK/lq
         XkDQ==
X-Gm-Message-State: AB4q+uEuVSOjNCD9ZhlK5lbBAKE3rrBmYNBroFiTaKdtlLmSCp8C8i3x
	HKXlU3GvW50PUg5Q/J9thPjMhBH4YlifulZw1c+cAC9KsOayP5p09lNd2xQROFiaF+E7b8i8V0X
	wV/Gs9iDbVQN6ZIw8+Fv0LG8nXX7aCXOr3/4wE1+4rM1wfeiE1uGg/2s/Puuz8ah8y7GP65fT6P
	r1rYeL2/SQaLTlGtrQ+vOr6lS5wDEXZZfXpgCNfTIJJFS0BZIXluh1my4B8AQcOkVyeKXwcLDt
X-Received: from japt5.prod.google.com ([2002:a02:cca5:0:b0:620:21a7:2fc2])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a10:b0:57f:e08:1e2c with SMTP id 5614622812f47-5899c4c0273mr3254108b6e.12.1797980891009;
 Tue, 22 Dec 2026 15:08:11 -0800 (PST)
Date: Tue, 22 Dec 2026 23:08:10 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222230810.3578421-1-zhenwenliang@google.com>
Subject: [PATCH] USB: usblcd: fix use-after-free of the interface on release
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

lcd_release() calls usb_autopm_put_interface() on dev->interface, but
the driver holds no reference to the interface, which is freed when the
device is unplugged. So closing /dev/lcdN after the device has been
disconnected is a use-after-free.

Take a reference to the interface in probe and drop it in lcd_delete(),
as usb-skeleton does since commit 5c290a5e42c3 ("USB: usb-skeleton: fix
runtime PM after driver unbind").

Reproduced on next-20261210 with KASAN and a USBLCD emulated by a gadget
on dummy_hcd: closing the device after unplugging it gave a
slab-use-after-free in usb_autopm_put_interface() from lcd_release() in
4 of 4 runs; with this patch, the close is clean (6 of 6). Not tested on
hardware.

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 7bbe990c989e ("USB: autosuspend for usblcd")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/misc/usblcd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/usblcd.c b/drivers/usb/misc/usblcd.c
index f794695dea9d..1b4d4f22ad7a 100644
--- a/drivers/usb/misc/usblcd.c
+++ b/drivers/usb/misc/usblcd.c
@@ -69,6 +69,7 @@ static void lcd_delete(struct kref *kref)
 	struct usb_lcd *dev = to_lcd_dev(kref);
 
 	usb_put_dev(dev->udev);
+	usb_put_intf(dev->interface);
 	kfree(dev->bulk_in_buffer);
 	kfree(dev);
 }
@@ -333,7 +334,7 @@ static int lcd_probe(struct usb_interface *interface,
 	init_usb_anchor(&dev->submitted);
 
 	dev->udev = usb_get_dev(interface_to_usbdev(interface));
-	dev->interface = interface;
+	dev->interface = usb_get_intf(interface);
 
 	if (le16_to_cpu(dev->udev->descriptor.idProduct) != 0x0001) {
 		dev_warn(&interface->dev, "USBLCD model not supported.\n");
-- 
2.98.0.rc2.307.g244b56dba8-goog

