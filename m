Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597739;
	b=5QVEOwgm43BmnNkLfCzVxRjjWJz5Bjxon1kr+LVko0HwruMzHFrOegBa7FNjuhDKnXcv
	 UsIdq7gpltf2WGYkl0+WbbSaIflnMIy9Q5mRgUKmMAqdC4kdxGUQrpRWRB8r0IMaEW83V
	 AuHHpqh8ccK3vps9nue+yaOQT+6RmwYx1bn423yFwhtrUxyRb6VJD0WBRXSWe/wSVRO05
	 U2BmzSwtnwWh3ATw1yjWmqVj2O0zu0NqWCWKNGWl9D93Uy8sG4fviVtkkTf+5FHLQ8FLd
	 ZbEA+wiWFj0B6cMCPx/fxzZud7F8bjDAyF5P2Xfrnu+pojYmgQfS+QjJfM8nWP0dnMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9188xMEv41Jo6AXjpMOqiSJhR6OxZ4XIU5Y6T7q1nlg=;
	b=EHAOV4cnBubKF0gxosmSXuGdrl9XDZt03az8ar8p2ZWJ1jifdpwQWuDOF1RNuvQUZ1J8
	 RUIdH9NOvFXsVPDG3MUVsLpLdw3NusCJ7229b2EzXf44534vonWXNs41j9Eij6z1NirUl
	 PlU4DpcZ/2xA8Uux9Swoex9QZ38hnlbzOHgMAgCdRhSYeDDqMRCl/0BujXnoBHgjq5oKI
	 gwYYQc82IDumoTJGuNBXta6SlRZSgFJoJfkbJcgrzy+cTbZS7i9qaDDjLOWu6eb5Xj/ko
	 BCf+d6AnDBmfX/2+hUloVztSxmj26tGUdyVZZ5rJ8zxIIqSWHq8O3T5aLEOtnokS8EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTXplklM;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB69606A6A5
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB69606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTXplklM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so15086245e9.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797597736; x=1798202536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9188xMEv41Jo6AXjpMOqiSJhR6OxZ4XIU5Y6T7q1nlg=;
        b=JTXplklMRcGQDPOsz0ZECZPpN+0LE4kxxcFVQrQMw41L1trFLp2Hf05hw/JIcktGq3
         koor7hbMkKKLeNfCizo+M1muoAjEI/j0zG1npUqEFpy+kSh7F7/CmwQ8hFq7ypmzbZdP
         UNyTnEVSxtlXNQwSHOpofmGr03bXYA5iNGWIA4AcnC7/MkYPaMgxgRsP99jj2wxo/JQR
         VcNI3MRS16XoPHRBagzUPBRdY6gC8lrXjsXtkY5Rch2L5wvyetvMa3crsDGKYs8vGl8V
         lN6kC95eLlrz49z2SboJD7H2a1Vz6Oi53R3Q5F7TS7PdR5qJzFrGqAxAzzdcbVcejxl9
         jRYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597736; x=1798202536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9188xMEv41Jo6AXjpMOqiSJhR6OxZ4XIU5Y6T7q1nlg=;
        b=tsWYMeOO3m+LWDXSpoEaAlJIbX3m9LH5dHusR9k5pouuUi2W6admFcyyiGIv3max0l
         8lap7bx4j22Lmp9uSv7Tscv9byYy6j9NGowWrwXRtj9bTO9Xi18B+EDCtV7Yo2BVfE8F
         /2Ga4L5sx74LBKwbDZt+EBkXDnMwd6Fus/4rgorv8+jqN+C1fZC3uoK8Xjsr2HE9dViZ
         fyYrYEi1GncDFn2M7sExtsH3s+94Jp6iDFJfjPma8OxVqkjpD1geUbgYx3n9r/z0tNOP
         igin7kqldBcbV/yH/6Fm399a95IKKG+LoqilOv7zKd4SdGFZplCW2z2QiK8AE27Xn5et
         FJ8A==
X-Gm-Message-State: AB4q+uGNwf9C6xHngHU2xsBLHJMLBoEVuwkqCJoRI7rWw+WHDhsGfXUs
	CmpjjoMq0mF9hMmqfGpGSPP5kQjNC9+7SqYDfSqr4BhzZuZ6MLIrj2LJ
X-Gm-Gg: AZFdTZcHZJArQqxlDtuWna8LMt3vIGJ5OxMu+70IlBN+sLqOsccqL3ESnneO+lPSPXy
	IWFtC1Yk7220wd6tbB1Y5m38CJ37bP8Em3PupD4pztvYAERqcrnd8VgOEqCR6vY/fugyLV6yOst
	T8Y8pHpNRDCdXEhefVSxwMtVSO/iRCwrtrwCaWiKfLmltOwuB+Ua3xfU2DpK9cSZPtK/ZQdKq2k
	m/egFJZjEX7e/qZxLGLH2CGV9xo0SxxZRgyUgysxkoeAL7sFVX9TNM2aRy6EIw6zReXIF2iHuvN
	+mJiZhNBGRIbGrhLAkcg2JU4SWQ29ZrFbFhcEeNyYxzFAQMqjeMcc4jR6iFM+qwKvzdkUBs2pAN
	pDLgJ9Q9AdCCpw7EMT+fdK7edBkM4N3LMugQ9ZSi/SnIAXb5Cv6XLJNWIP3Sz3uFhVXnqWe7V/I
	qipxcsu215E07wWOFxOGk0vPWHiZFbcPyO27FXPYmGv/ha8X2GsB2YFnWH6Tda4NXO4VlWFw/l8
	snpfz+jP5pTx+zktSMFqr9MpGpMty8qz1JT7dge4d/8XRk616DM0+34+BnlcaIcwQePObSxGWyV
	NGVOERKhzIvgZjGlnjCE9ZQn4f0Z4AeX+zhAQq71e5sY9sfapKGRmb5aaW+b6IVPWqusCyzvgFj
	a7SJfafGoe4NiZmIuhzRZR0kngQ==
X-Received: by 2002:a05:600c:19cb:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bd9e126f56mr100491985e9.30.1797597734905;
        Fri, 18 Dec 2026 04:42:14 -0800 (PST)
Received: from Nayar-PC.. (176.pool90-77-68.dynamic.orange.es. [90.77.68.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm262613715e9.13.2026.12.18.04.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:42:14 -0800 (PST)
From: Javier del Campo <jdcr977@gmail.com>
To: johan@kernel.org,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org
Subject: [PATCH v2] USB: serial: cp210x: add Harley-Davidson Super Tuner ID
Date: Fri, 18 Dec 2026 13:42:12 +0100
Message-ID: <20261218124212.3896660-1-jdcr977@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215222937.570274-1-jdcr977@gmail.com>
References: <20261215222937.570274-1-jdcr977@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the USB ID for the Harley-Davidson Super Tuner, a vehicle
communications interface (VCI) sold for use with the Screamin' Eagle
Pro Super Tuner software.

The USB vendor ID is registered to Bosch Automotive Service Solutions
(formerly SPX), who build the interface for Harley-Davidson. The USB-UART
bridge is a Silicon Labs CP210x programmed with the vendor's ID and has the
usual interface layout (vendor-specific class, two bulk endpoints):

  idVendor           0x125e Silicon Labs
  idProduct          0x1802 Harley-Davidson Super Tun
  bcdDevice            1.00
  iManufacturer         1 Silicon Labs
  iProduct                2 Harley-Davidson Super Tun
  iSerial                 3 0001
  Interface Descriptor:
    bInterfaceNumber        0
    bNumEndpoints           2
    bInterfaceClass       255 Vendor Specific Class
    bInterfaceSubClass      0
    bInterfaceProtocol      0
    Endpoint Descriptor:
      bEndpointAddress     0x81  EP 1 IN
      bmAttributes            2
        Transfer Type            Bulk
      wMaxPacketSize     0x0040  1x 64 bytes
    Endpoint Descriptor:
      bEndpointAddress     0x01  EP 1 OUT
      bmAttributes            2
        Transfer Type            Bulk
      wMaxPacketSize     0x0040  1x 64 bytes

Without the ID, no driver binds and no tty is created; users currently
have to add it manually:

  echo 125e 1802 > /sys/bus/usb-serial/drivers/cp210x/new_id

Tested on x86 with the Super Tuner: after binding the device to cp210x with
new_id, /dev/ttyUSB0 is created and the interface works at 115200 baud.

Signed-off-by: Javier del Campo <jdcr977@gmail.com>
---

Changes in v2:
  - insert the device ID in sorted order, as requested
  - drop the claim about Street Tuner software (only Super Tuner units were seen)

 drivers/usb/serial/cp210x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/cp210x.c b/drivers/usb/serial/cp210x.c
index c3f9add98..8a15a1c3d 100644
--- a/drivers/usb/serial/cp210x.c
+++ b/drivers/usb/serial/cp210x.c
@@ -181,6 +181,7 @@ static const struct usb_device_id id_table[] = {
 	{ USB_DEVICE(0x10C5, 0xEA61) }, /* Silicon Labs MobiData GPRS USB Modem */
 	{ USB_DEVICE(0x10CE, 0xEA6A) }, /* Silicon Labs MobiData GPRS USB Modem 100EU */
 	{ USB_DEVICE(0x11CA, 0x0212) }, /* Verifone USB to Printer (UART, CP2102) */
+	{ USB_DEVICE(0x125E, 0x1802) }, /* Harley-Davidson Super Tuner */
 	{ USB_DEVICE(0x12B8, 0xEC60) }, /* Link G4 ECU */
 	{ USB_DEVICE(0x12B8, 0xEC62) }, /* Link G4+ ECU */
 	{ USB_DEVICE(0x13AD, 0x9999) }, /* Baltech card reader */
-- 
2.43.0

