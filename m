Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.210.91.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691997;
	b=tXJex+IIupPhVHFPf6+qiUSnG75kkMWTk8q/i5gryOg045JF5guWlFe/sObY/a4ZbISW
	 P+NV+C3ocuJhz5yMonrOAO3fcl2N3sbC/rtn3hktPEYmuKABgm779AVRWCdT5wY2zZ9+F
	 V+y2VUsz3CF8eeGkDeds53ZLAZqenTr2r+bocThfMinYtbFeu0fiMkQMTEx/z2yX4bxV0
	 rXhF4xuILAM6Z5PvJyT30MSYf4toqAT+PpizT/2DB/+1+WXfsCgkSHLUs730PajBcEZ2i
	 bDsZDZ9K8yOHD/FYAajq4/JDboRmud26tNAsL3ueC759/2VBvs/uoBhDfFVip0cWb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691997;
	h=DMARC-Filter:Received:Received:Received:Received:Date:From:To:Cc:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:deliveryReport:X-Authenticated-User:
	 X-Zimbra-Message-Verification:Thread-Index:Thread-Topic:
	 x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE:
	 DKIM-Signature;
	bh=HB/hmgItvC2V5m1jqyZM/bl1XhDhfeF/RHbCHWtEsu0=;
	b=o1ZaFenr9iFy/VmDQweXPumjOg2LgcAU8jAn75Hj2G2LnFavba4Tgo27vPDTO8YxJ0Zn
	 6dw3zDJeiqNxJzZLUnOkqLBRZwm1n7Qs3f4Vm0XncBjnYKv4ki3NbLDsidU4yD1A/vh3Z
	 ae1GZ5rwciOBsJ5aPdONQuAuj+3EWhml3sZlkkWtEd3n2E/j2pMHUiB6f1KlRFa/Z92B+
	 5CVcwpa7tWW4aWDVJnlRENey6e4YZ9ZGzW/Oy7ioOlfPVu0BWczP7NfC8it6XDZ2l0UeE
	 1OjZH7rfFd2hOf+SjjrHXFxnfxxgiBdxWBObre5wmJjZ+38/iscI2YTNel2Sy0zkWfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=walker.earth;
	spf=pass smtp.mailfrom=walker.earth;
	dkim=pass header.d=walker.earth header.i=@walker.earth header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=YppkzYKI;
	arc=none smtp.remote-ip=51.210.91.57
Received: from smtpout8.mo540.mail-out.ovh.net (smtpout8.mo540.mail-out.ovh.net [51.210.91.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752C7606A33A
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 01:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752C7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=walker.earth
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=walker.earth
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=walker.earth header.i=@walker.earth header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=YppkzYKI
Received: from director1.derp.mail-out.ovh.net (director1.derp.mail-out.ovh.net [79.137.60.221])
	by mo540.mail-out.ovh.net (Postfix) with ESMTPS id 4jk1506R16z42tn;
	Tue,  8 Dec 2026 01:06:28 +0000 (UTC)
Received: from director1.derp.mail-out.ovh.net (director1.derp.mail-out.ovh.net. [127.0.0.1])
        by director1.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <johan@kernel.org>; Tue,  8 Dec 2026 01:06:28 +0000 (UTC)
Received: from mta3.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.54.94])
	by director1.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jk1505qXHz5vM3;
	Tue,  8 Dec 2026 01:06:28 +0000 (UTC)
Received: from mailstore81.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.1.8.81])
	by mta3.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTP id BE1879421DF;
	Tue,  8 Dec 2026 01:06:28 +0000 (UTC)
Date: Tue, 8 Dec 2026 01:06:28 +0000 (UTC)
From: Maurice Walker <maurice@walker.earth>
To: Johan Hovold <johan@kernel.org>
Cc: linux-usb <linux-usb@vger.kernel.org>
Message-ID: <1423156321.18518638.1796691958932.JavaMail.zimbra@walker.earth>
Subject: [PATCH 2/2] usb: serial: option: TCL IK41 / IK42, support RNDIS
 mode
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
Content-Transfer-Encoding: 7bit
deliveryReport: false
X-Authenticated-User: maurice@walker.earth
X-Zimbra-Message-Verification: hash=SHA256;guid=ZDY0MWEyMzNlZjk5MDM5MWY2ODlmNjBhMWYxMjE2NTIwZDVlZDkzMjYyZTZmMWFhOWUwN2M0YTA4YjU0YWNjNw==
Thread-Index: TCTj3YnBQlb/K2EyeBjQMfl7Gc12xA==
Thread-Topic: serial: option: TCL IK41 / IK42, support RNDIS mode
x-ovh-tracer-id: 6346697774936392469
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEz0W8qtlJjFlxXYYGfuDp5kJqPOXIqD1SQvC9GaHCcAMJ22XTVxcxnra6nJMUewvh+DLHQujetI6nE9Zaa00C9GPN0k5EZB+ZDv8StKsxlJl5gGx2g1RwZ5KIQzS030wf4LBX7m8uq2nmf/wLjO666knAUw7fs9OUoeSBtfHtx18ZsJWEPzUE8UxPjFoKEZU3+xIFj8Xxfk9kbZjXriXN0ebG7wylzqSJpdWF7uBnd8d4J7sp/pWu6hiKXQ3WR6wotgLLp1+bH7/AneHRWfCzLhoINDYPp1INE81zoCdfirp+DW7O5wmzPI3wH6rwhl/oqpOnunYQVwJAkIhff14UHXpE6YlIkhyJn1mwN06lPlyzcAJwghMigXTbuFxtG8EX51WCF0soUTmMKr3Y7EESHZn4h2K8TAmIsfhgZAg7ET+N4s/Nzky+4+vsi34zUvMEvqp2N7GupH+sjwx8OsArdiU5QkxAYvT5CW9KR6IARytKAJhuXj3aqh9vaSpuqqf5S5qrquc0CKXx0KRbRSkEiIwjAxaJITf+LZXWZC4Je/2JKbqKplGC2v1gVxXOj47eWdWHcLX7STt8kVUL8kNhpI4gC6JVRhIB4gV8SX9umEtxSMAlbvetzDlIcvgSp7RXaSYGZQFYnHNIE2X0r+5PyY53jVrdYKBQ4fzneTTAIow
DKIM-Signature: a=rsa-sha256; bh=HB/hmgItvC2V5m1jqyZM/bl1XhDhfeF/RHbCHWtEsu0=;
 c=relaxed/relaxed; d=walker.earth; h=From; s=ovhmo-selector-1;
 t=1796691988; v=1;
 b=YppkzYKIE19xfqRL+xBg46vpvdAThB9pGdTm62Ub0bbEDXsmPjfuCjqpIGcDxq1NF5/ULnD2
 fYp6GqwHIpGgYQsAY18V9cm50/j8BGSU9Wcf/xhT/EObvHcKm1oTVnLJEeGJECBkIFwjI85e0v4
 URoVjDI/vwf0oCW3GrYuRGbw8GsaMcAYIzY9v6YT9GBeS/IHYS3itYmBbsy5XpV9vaky9ck1phD
 j1G4gdIOBDYEvnD9fUlsbJMo3evy5QTbRJlj54rfxz/TFAE0dIU2McPdMArQasWxhgqHrEL+Lo5
 8aIOeKFmEeIfIxDxJRXdjFIHGdCaQvDhvBHYohGfcLp7Q==

TCL (Alcatel) IK41 / IK42 series devices in RNDIS mode have 4 interfaces:
0 + 1 are RNDIS control and data, 2 + 3 are the serial ports.

P:  Vendor=1bbb ProdID=01aa Rev=10.00
S:  Manufacturer=TCL
S:  Product=Mobilebroadband
S:  SerialNumber=1234567890ABCDE
C:  #Ifs= 4 Cfg#= 1 Atr=80 MxPwr=500mA
I:  If#= 0 Alt= 0 #EPs= 1 Cls=e0(wlcon) Sub=01 Prot=03 Driver=rndis_host
I:  If#= 1 Alt= 0 #EPs= 2 Cls=0a(data ) Sub=00 Prot=00 Driver=rndis_host
I:  If#= 2 Alt= 0 #EPs= 3 Cls=ff(vend.) Sub=00 Prot=00 Driver=option
I:  If#= 3 Alt= 0 #EPs= 2 Cls=ff(vend.) Sub=ff Prot=ff Driver=option

Signed-off-by: Maurice Walker <maurice@walker.earth>
---
 drivers/usb/serial/option.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/serial/option.c b/drivers/usb/serial/option.c
index 052709577feb..1eb2388a4b6d 100644
--- a/drivers/usb/serial/option.c
+++ b/drivers/usb/serial/option.c
@@ -392,6 +392,7 @@ static void option_instat_callback(struct urb *urb);
 #define ALCATEL_PRODUCT_X220_X500D             0x0017
 #define ALCATEL_PRODUCT_IK41_IK42_MBIM         0x00b6
 #define ALCATEL_PRODUCT_L100V                  0x011e
+#define ALCATEL_PRODUCT_IK41_IK42_RNDIS        0x01aa
 #define ALCATEL_PRODUCT_L800MA                 0x0203
 
 #define PIRELLI_VENDOR_ID                      0x1266
@@ -2191,6 +2192,7 @@ static const struct usb_device_id option_ids[] = {
        { USB_DEVICE(ALCATEL_VENDOR_ID, 0x0052),
          .driver_info = RSVD(6) },
        { USB_DEVICE_INTERFACE_CLASS(ALCATEL_VENDOR_ID, ALCATEL_PRODUCT_IK41_IK42_MBIM, 0xff) },
+       { USB_DEVICE_INTERFACE_CLASS(ALCATEL_VENDOR_ID, ALCATEL_PRODUCT_IK41_IK42_RNDIS, 0xff) },
        { USB_DEVICE(ALCATEL_VENDOR_ID, 0x00b7),
          .driver_info = RSVD(5) },
        { USB_DEVICE(ALCATEL_VENDOR_ID, ALCATEL_PRODUCT_L100V),
-- 
2.56.1
