Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.210.91.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691994;
	b=nrDWfxvl2oLhIzXe+Rk30an0fakfPGubmvIwND2lfYLvj2ViRRWYvQUMd+bV039gdXMP
	 lZvWJyKtErcdBlyfCOer9hHTSBrcAzMfbJyOCvRcth3Q9oqVueUPxUTJuW67gE6xOXEtE
	 AfeGhFLR57wrE/JHfCwQEEKzixiyRiQD9jZfIo68UYodWXs5fdGUS93kLFK+Fu0IQDAFo
	 LaRSsP5gmgNXAmEw80ohJ5P4uT8V6aSos8wO+IFl4+tsZsxMC+pV4nu1vJOKYb2lYOTWJ
	 BdNxDKcdA5BjDqW3ufDgPfExvzbOFcKhIEmqMVN3AZAJrpave9pmLg0YIbB0XrMnEMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691994;
	h=DMARC-Filter:Received:Received:Received:Received:Date:From:To:Cc:
	 Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:deliveryReport:X-Authenticated-User:
	 X-Zimbra-Message-Verification:Thread-Index:Thread-Topic:
	 x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE:
	 DKIM-Signature;
	bh=2cdBVRpn7aCEjIaMrpAC+JPiFKI0GHM/hQornEjdHiQ=;
	b=PLNZ6sjDc+yYuoKWBU/4wrSLShfuZH0n389ilkzfFkiVVAnEhTrSk79W91cqvWZqlFu0
	 XEPviAu+lWzS+OMjdDdQGh+K40qU8OERkB08xR365Sgax769r26edUqYl7n/v+CF86CfV
	 aKIeyjCKB2MMRo0XQyam9TpQTac1G23YwTDxAeglFyf/R4rNChy0+dm7w6pG3TXfvoJt4
	 etPlI7aIW2je0vsxIyianjqkGkE/wmwbEmbG5u2edqnwbSOSwFmFVJApZXYtqeQj8nL6a
	 92iUbYj8J7dMaWsxkgGENHVM6IWgbvlPEeyq7KXuz3I5z1OjaB+3Et33eSPEXjIY06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=walker.earth;
	spf=pass smtp.mailfrom=walker.earth;
	dkim=pass header.d=walker.earth header.i=@walker.earth header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=q5u1DcQl;
	arc=none smtp.remote-ip=51.210.91.25
Received: from smtpout6.mo537.mail-out.ovh.net (smtpout6.mo537.mail-out.ovh.net [51.210.91.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981D0606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 01:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=walker.earth
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=walker.earth
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=walker.earth header.i=@walker.earth header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=q5u1DcQl
Received: from director5.derp.mail-out.ovh.net (director5.derp.mail-out.ovh.net [79.137.60.225])
	by mo537.mail-out.ovh.net (Postfix) with ESMTPS id 4jk14v6sf5z3wwK;
	Tue,  8 Dec 2026 01:06:23 +0000 (UTC)
Received: from director5.derp.mail-out.ovh.net (director5.derp.mail-out.ovh.net. [127.0.0.1])
        by director5.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <johan@kernel.org>; Tue,  8 Dec 2026 01:06:23 +0000 (UTC)
Received: from mta3.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.109.254.81])
	by director5.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jk14v68Pmz6M1w;
	Tue,  8 Dec 2026 01:06:23 +0000 (UTC)
Received: from mailstore81.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.1.8.81])
	by mta3.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTP id C7BE99421CF;
	Tue,  8 Dec 2026 01:06:23 +0000 (UTC)
Date: Tue, 8 Dec 2026 01:06:23 +0000 (UTC)
From: Maurice Walker <maurice@walker.earth>
To: Johan Hovold <johan@kernel.org>
Cc: linux-usb <linux-usb@vger.kernel.org>
Message-ID: <238992317.18518625.1796691953977.JavaMail.zimbra@walker.earth>
Subject: [PATCH 1/2] usb: serial: option: TCL IK41 / IK42 (MBIM), only bind
 serial ports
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
X-Zimbra-Message-Verification: hash=SHA256;guid=OTQwODViYmEyMGY5MmI3YmNkZDVlZDZjNzAwMzllYTU5ODg5NThhZWZiZTA1YTY2NjU4YTFkMmU3MjMxNzcyZA==
Thread-Index: DPxgVapuO8MIx5+7awU3FbomJAslCw==
Thread-Topic: serial: option: TCL IK41 / IK42 (MBIM), only bind serial ports
x-ovh-tracer-id: 6345290401788035861
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFrJv7/PeqOm2YVwyjmfDkAvZpTIlIJVfTnMN1qJg7Pga/HvrTMqpeDDuLWAsbR08AQ+myOKESWj5UC1fZpFqvJbAfczLTADSS3g9rSdcPJk2Qvb48ePC1k0yfMmg/bLk8WEN//eYUk0qVWVJfrknv9L0rQL3hMheRxXGYwGVhu+uVZyTBE+RCVikrVQUfNttO6DUpCzeQcCEt5bOEVTxYfIVDjGsznpWBsuPIgg6jegajO7R134+fyLh465vS43i1H5a8zrn3XVOvzC/i8k528Hn/mSuNtKWTsvpNn5Kp393JdaxdYUclIiWM72/+rpxAp2Pts6xO52euYmPmm6hjsYL9GYUrJunSWgt47OIj1bOwunUtVbAv1rsGyZk/Dwjf5cooveFmxD8kTGZ0MR61eCtCQJro/nBuLuvYC0/BqtIjFrt699otaCZCatzZbMZX29yncfTbkloulTaTNgd2VMVjHiWAzQrSZMKXKW88JsFNjLLRhrHD/A1igKMdyW7FBgCH77+1u6k22aPAxa/ayyUjijXQalTNLak6agVmWp7rWL35R5+Q6ah9IB/s4/PKgbSxCSSlzdrJmVA5PHKEx6vtm5aAnNSyrBFMWyQoYxB84aH+Ro9cE33z2pastMgD2XnTOd9ykxHOOM78inDXyOtyCC9IMHwqSnF1F9IjS1g
DKIM-Signature: a=rsa-sha256; bh=2cdBVRpn7aCEjIaMrpAC+JPiFKI0GHM/hQornEjdHiQ=;
 c=relaxed/relaxed; d=walker.earth; h=From; s=ovhmo-selector-1;
 t=1796691984; v=1;
 b=q5u1DcQlSm5CZrdmXanTRcmKm6P2Gty2PZBrZlVw4qKWvj8JIhvAnBzpj/TyhBHubC03Y6/O
 KfD/FbtK4MwTQD3UfEseV3wVX5klp0ZVlRQRSQ2FKEnyawPDsbt35fU87tYPbR+l3XCVe0GbkR3
 2mBErZ/TZIsPM1U3LP+S6W0ct0DY7BMLLpCbpnZ9B0DYG/hTKsJuZYOSWmsP7VoeFPFgsdBGI+3
 0XpYYt1hil5SLLBfGON+cRyibEEwX2gHL2arIv4dF4gDGgHHWfYElwYv5N8vhKR68m6Aev8fJs8
 T49Lg10oAShKyXAmoGFYeotV0pv5gFoZyYgNeIC5vEWWQ==

TCL (Alcatel) IK41 / IK42 series devices in MBIM mode have 5 interfaces:
0, 1, 2 are the serial ports, 3 + 4 are MBIM control + data.
The option driver only reserves interface 3 (MBIM control).
If the cdc_mbim driver gets loaded too late during boot, the option driver
claims the MBIM data interface and cdc_mbim fails to bind.
Fix: Instead of reserving interface 3, explicitly bind class 0xff only.

P:  Vendor=1bbb ProdID=00b6 Rev=10.00
S:  Manufacturer=TCL
S:  Product=Mobilebroadband
S:  SerialNumber=1234567890ABCDE
C:  #Ifs= 5 Cfg#= 1 Atr=80 MxPwr=500mA
I:  If#= 0 Alt= 0 #EPs= 3 Cls=ff(vend.) Sub=00 Prot=00 Driver=option
I:  If#= 1 Alt= 0 #EPs= 2 Cls=ff(vend.) Sub=ff Prot=ff Driver=option
I:  If#= 2 Alt= 0 #EPs= 3 Cls=ff(vend.) Sub=00 Prot=00 Driver=option
I:  If#= 3 Alt= 0 #EPs= 1 Cls=02(commc) Sub=0e Prot=00 Driver=cdc_mbim
I:  If#= 4 Alt= 1 #EPs= 2 Cls=0a(data ) Sub=00 Prot=02 Driver=cdc_mbim

Link: https://github.com/Stefan-Heimersheim/subspace-relay#alcatel-modem-quirks-and-recovery

Signed-off-by: Maurice Walker <maurice@walker.earth>
---
Relevant journalctl output:
kernel: usb 1-3.1: New USB device found, idVendor=1bbb, idProduct=00b6, bcdDevice=10.00
kernel: usb 1-3.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
kernel: usb 1-3.1: Product: Mobilebroadband
kernel: usb 1-3.1: Manufacturer: TCL
kernel: usb 1-3.1: SerialNumber: 1234567890ABCDE
kernel: usbcore: registered new interface driver option
kernel: usbserial: USB Serial support registered for GSM modem (1-port)
kernel: option 1-3.1:1.0: GSM modem (1-port) converter detected
kernel: usb 1-3.1: GSM modem (1-port) converter now attached to ttyUSB0
kernel: option 1-3.1:1.1: GSM modem (1-port) converter detected
kernel: usb 1-3.1: GSM modem (1-port) converter now attached to ttyUSB1
kernel: option 1-3.1:1.2: GSM modem (1-port) converter detected
kernel: usb 1-3.1: GSM modem (1-port) converter now attached to ttyUSB2
kernel: option 1-3.1:1.4: GSM modem (1-port) converter detected
[...]
kernel: cdc_mbim 1-3.1:1.3: failed to claim data intf
kernel: cdc_mbim 1-3.1:1.3: bind() failure
kernel: usbcore: registered new interface driver cdc_mbim

 drivers/usb/serial/option.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/serial/option.c b/drivers/usb/serial/option.c
index 65506f6e1502..052709577feb 100644
--- a/drivers/usb/serial/option.c
+++ b/drivers/usb/serial/option.c
@@ -390,6 +390,7 @@ static void option_instat_callback(struct urb *urb);
 #define ALCATEL_VENDOR_ID                      0x1bbb
 #define ALCATEL_PRODUCT_X060S_X200             0x0000
 #define ALCATEL_PRODUCT_X220_X500D             0x0017
+#define ALCATEL_PRODUCT_IK41_IK42_MBIM         0x00b6
 #define ALCATEL_PRODUCT_L100V                  0x011e
 #define ALCATEL_PRODUCT_L800MA                 0x0203
 
@@ -2189,8 +2190,7 @@ static const struct usb_device_id option_ids[] = {
          .driver_info = RSVD(6) },
        { USB_DEVICE(ALCATEL_VENDOR_ID, 0x0052),
          .driver_info = RSVD(6) },
-       { USB_DEVICE(ALCATEL_VENDOR_ID, 0x00b6),
-         .driver_info = RSVD(3) },
+       { USB_DEVICE_INTERFACE_CLASS(ALCATEL_VENDOR_ID, ALCATEL_PRODUCT_IK41_IK42_MBIM, 0xff) },
        { USB_DEVICE(ALCATEL_VENDOR_ID, 0x00b7),
          .driver_info = RSVD(5) },
        { USB_DEVICE(ALCATEL_VENDOR_ID, ALCATEL_PRODUCT_L100V),
-- 
2.56.1
