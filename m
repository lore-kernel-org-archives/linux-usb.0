Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064045;
	b=Gp0j8SXtYp2jPoMvG1xSBCox2htmLSEi8g0FaXYXftJJRALerllE5sd1kjElRDNWYLSr
	 wjVRD7SIaWK9WjgFxcEOsirgNG4SYPOb7m+UuP9bTuZe4sVt1fvO9kEljiTxRUsJGNCSc
	 xwC0cAQkmRPP3aqjuewH+Z7nzGSIXcY2XdyF6AlYx2RK/772sNAjU6/kO+NaynqfMx2Y6
	 AhQ0B/q7i5tQ6Bh4AJDrf/rgAb7v0ddclUuab/9KXg5/OgCsoRfXr0WRQ0qeO6K7d79/J
	 99pbEo6JHYOk3b1bem4eOPvQ1fl85BC10zO+cdi1IR7QKV4oM9P3T3i/GsN/WTbq9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uAk4kWHuf3DR6E49dUjsn753EfanIFmUsqOsQ3fICJc=;
	b=emYp34+B1fmpP2gatb07JwbOEjq7WfCG/s+1CpBoN2i8RJLDoVicCLhCudQyMQGSnIFo
	 IdrHDTzIT6VTk7+KI4WOIhxaycxpeX3cmbDRf24xBLE+VSYSgYSk5lOrbJXKYOhxHkm47
	 tNouaHHuHchn2qQmTXVu+K8G38106+r+MwFC0eGU7b0yRMIDDGzEjsmKZyq7YTXBmm35H
	 SWNjuoMMAwmiNffg7/JwCPAjY5+g2qkqITyCxhysECDRrMTFvqLWkwL/mABsmruMHPGbX
	 QZEPfm+/tKZDmc7CpP5xIC2V66eXrsz2RwZuIOWYZ9nvR/6smTDW5qqI9p3yGjD2I3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=J7Sd4sMC;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7F1606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=J7Sd4sMC
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 8FA4C3FCD6
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797064038;
	bh=uAk4kWHuf3DR6E49dUjsn753EfanIFmUsqOsQ3fICJc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=J7Sd4sMCl7y7DFf+Uvzqj/pl8BzFTkE7nFBRj3MNMFXozcFcHI7so9Vu8qIWAvjSb
	 F2CjINEXgvu9O4XyFupcekt3cwxDCWoLsB7hvwesWbkPW2CI2aqKTmJLvJ0uaWLQ6n
	 wkBYNVSDkBFS62TWS5oxBG2LOPESR0zjROiPq0sdtwq4pTqz/DVXdSnZW2qWt7D7cu
	 6Nu5AhD1dHp04j2cNzgi3NjPtxW2Tb3KWel+dKEpsvh+WltqnlcQifOdgb9CKyuTps
	 1cbVhK2eOg0ARQMwdqt+kxAOPPOEaCwAuIWOjZwDr6CKC2FHI3I6O7oeW8ve3+QqiV
	 JDYZqSQeAZhW8um0pkq59Bv609Pbu29tncwzfH9/n9TQ8ivBuJQh+pjBcf3IpxqCDp
	 KLqSt8ssx0eQZc0Ck8r7mVZvKrK7XdqfRhsTQOjyOmQ8Ekb31UdUcf74Q+nG/PJKIw
	 YkJHiUiCaTozruNhOfTBHmco/LF6xVaeS0Z0kPQUznQXAT6OAO0Y2ixzCyh2dVQLPq
	 sLOsuk2WG4uFeKVfkBba+aqKEHZocBOQt2PbW5lIIsu75cBW/vrDDkBZRsDNPaMuJx
	 I6cmKPpl4PogEVlBiM0xtVKtp7oN4q5xG1hVeetzQ09XAA+it0mEf03Z/C4AywMihF
	 +BYOsO+wswuCk+edYqQ3dKPY=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1700461a91.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 00:27:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064037; x=1797668837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uAk4kWHuf3DR6E49dUjsn753EfanIFmUsqOsQ3fICJc=;
        b=e8sB80qk2GS11+DJwUM6u7E3yPA5MVpmr4usMuCkRHI1bPqI9vH3upA6JlyOza6nC9
         GwOQlVFCKh+rHeQ/o+Q884wGqhe5gTTBay3MnaFmsn10tkRD8qyKIiwrqyTfq7/j1L/N
         pFHje0r74k+UcdvHSPIhL1ixVPdwy8prBNME6xGCGBoB9q8jKEXQKWKC6+UpXnS8KrkC
         HIoXBYYNNP17nCc7IfbhLmzJ9BRvBuzIQFE06IGP+sp0d4/fA/IZoZ6XFi/B11+GBiik
         ph6OdT41b6G/sDfvW3CDxMhXzDoQKYDMYrgrjPrV7SCedJ8UM+7g4tzY25a4tSRBzG+4
         4+1w==
X-Forwarded-Encrypted: i=1; AL+hErHa8o9r29t/Eo8fdj+5jwZcE/5E28X1wDQmhWSKYZqohOUHG7t7Ui96Kmf0Q0i8Hm9MIaXYJH0kZtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9fbcVIvINfZxWyQLs0cQSOPopurr7bk0LNJPZswcPkZbe6azZ
	NfdCK3lrjQ92KAbVlwfkw5+Gql/xWw0wtGpfwRN49Ot8RXBpETp4yykG4G/a2Rw/FpUOmcH3N/Y
	480A/p++BPqUdEb/pepsrgA3tcuw1U8porqmJnl9ySjmB3prjD2EXdDFCTe9NwU47/LjwxlRoSY
	b9hQVSvoGlGw==
X-Gm-Gg: AZFdTZcVe7VI0b1sNKJAO9KzkmwGHeS0IrGrO6V8Co35jDug3+nZNGvnqoi5dElNBSS
	NB6+P1HcWBRK2RosYf9sTbU6JMpvSUAls+80pjga270h79qvUPJ2uBCs0O7sUg2qmoGF179bKWa
	QoO71F8DmA+J2r9+iS8aeH/PaU6zwrscK4oOuTy1XptTBz59/+NqzS+qoFyr+E1U+po4Qj8jcFK
	uzcarQZa9jzsWWetLbjhdUpizSxpHSC7Jffa71S+yQ7A3Uwn5EAsT/112si6BfFvYqo5slI1aFj
	AvYZoBcDpQoz1Aqo+XCp4HLhvceJzeB+r2G9fn5o42Sa+1ZeGYNpRGDOUNyv5kVDa9+2ZDCtpCa
	ACHWGOGKCTLrPLAGNKT4MUz6mmxGTCj2NVfGIbY+uzgxLPB74oRyqnLLsOGkqXTbTL1BLZ/OrSg
	NuI0iBtjBtOsh5Gp24pnqxpaJx2WZbrcte9e0cy8D8EIegEP2LlcB0E/Mf2zRuuK7A8Y4=
X-Received: by 2002:a17:90b:514e:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b8e9fee615mr177964a91.49.1797064037017;
        Sat, 12 Dec 2026 00:27:17 -0800 (PST)
X-Received: by 2002:a17:90b:514e:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b8e9fee615mr177948a91.49.1797064036599;
        Sat, 12 Dec 2026 00:27:16 -0800 (PST)
Received: from resolute-linux.lxd (2001-b011-3808-be6e-a6cc-3bfc-3120-23b9.dynamic-ip6.hinet.net. [2001:b011:3808:be6e:a6cc:3bfc:3120:23b9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm7434131a91.10.2026.12.12.00.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:27:15 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Kannappan R <r.kannappan@intel.com>,
	Amardeep Rai <amardeep.rai@intel.com>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH 2/2] usb: core: limit the values of the eUSB2 isoc endpoint companion
Date: Sat, 12 Dec 2026 08:23:04 +0000
Message-ID: <20261212082304.238297-3-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212082304.238297-1-aristo.chen@canonical.com>
References: <20261212082304.238297-1-aristo.chen@canonical.com>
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

USB core limits the packet size of an endpoint to what its speed
allows, and the bytes per interval of a SuperSpeed endpoint to what
its burst and mult values allow. The values of an eUSB2 isochronous
endpoint companion descriptor have no such limits. Its wMaxPacketSize
can be up to 65535 and its dwBytesPerInterval can be any 32 bit
number.

These values are used as they are:

  - xHCI writes wMaxPacketSize to the Max Packet Size field of the
    endpoint context and uses it as the size of the bounce buffers
    of the endpoint ring.
  - xHCI writes dwBytesPerInterval to the Max ESIT Payload fields,
    which keep the low 24 bits, and to the Average TRB Length field,
    which keeps the low 16 bits.
  - usb_submit_urb() uses dwBytesPerInterval as the only limit for
    the length of an isochronous packet. It keeps the value in an
    int, so with 0x80000000 or more it rejects every URB.
  - uvcvideo and snd-usb-audio get dwBytesPerInterval from
    usb_endpoint_max_periodic_payload() and can multiply it by the
    number of packets per URB to get the size of their URB buffers.

A high speed packet carries at most 1024 bytes, and these endpoints
transfer at most 6 packets per interval. So a companion cannot
describe more than 6 * wMaxPacketSize bytes per interval, which is
6144 bytes for 1024 byte packets. With a dwBytesPerInterval of 0 the
endpoint cannot transfer any data.

Ignore a companion with a wMaxPacketSize above 1024 or with a
dwBytesPerInterval of 0, like one with a packet size of 0. Limit
dwBytesPerInterval to 6 * wMaxPacketSize and print a notice, like the
SuperSpeed code does for wBytesPerInterval.

With the checks that these drivers have today, I did not find a way
to write outside a buffer with too large values. This patch makes USB
core treat these values like the ones of other endpoints, so that the
users of the values do not have to do it.

The two upper limits come from the high speed packet size limit of
USB 2.0 and from the 6 packets per microframe that usb_submit_urb()
and xHCI already assume.

I do not have such a device or controller. I tested with a KUnit test
under User Mode Linux that is not part of this patch. A small gadget
driver on dummy_hcd returns the descriptors of such a device. Without
this patch, USB core uses a companion with a wMaxPacketSize of 5120
and one with a dwBytesPerInterval of 0, and with a dwBytesPerInterval
of 1000000 usb_submit_urb() accepts a packet of 6145 bytes. With this
patch, the first two companions are ignored, the third value is set
to 6144 and the packet is rejected. A valid companion is used as
before.

This patch and the test were written with an AI coding assistant.

Fixes: c749f058b437 ("USB: core: Add eUSB2 descriptor and parsing in USB core")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 drivers/usb/core/config.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/core/config.c b/drivers/usb/core/config.c
index d982b77015ad..4a2c961b2475 100644
--- a/drivers/usb/core/config.c
+++ b/drivers/usb/core/config.c
@@ -69,6 +69,7 @@ static void usb_parse_eusb2_isoc_endpoint_companion(struct device *ddev,
 {
 	struct usb_eusb2_isoc_ep_comp_descriptor *desc;
 	struct usb_descriptor_header *h;
+	unsigned int bytes, max_tx;
 
 	/*
 	 * eUSB2 isochronous endpoint companion descriptor for this endpoint
@@ -79,13 +80,27 @@ static void usb_parse_eusb2_isoc_endpoint_companion(struct device *ddev,
 
 		if (h->bDescriptorType == USB_DT_EUSB2_ISOC_ENDPOINT_COMP) {
 			desc = (struct usb_eusb2_isoc_ep_comp_descriptor *)buffer;
+			/* A high speed packet carries at most 1024 bytes */
 			if (h->bLength < USB_DT_EUSB2_ISOC_EP_COMP_SIZE ||
-			    !le16_to_cpu(desc->wMaxPacketSize)) {
+			    !le16_to_cpu(desc->wMaxPacketSize) ||
+			    le16_to_cpu(desc->wMaxPacketSize) > 1024 ||
+			    !le32_to_cpu(desc->dwBytesPerInterval)) {
 				dev_notice(ddev, "Invalid eUSB2 isoc ep 0x%X companion for config %d interface %d altsetting %d\n",
 					   ep->desc.bEndpointAddress, cfgno, inum, asnum);
 				return;
 			}
 			ep->eusb2_isoc_ep_comp = *desc;
+
+			/* These endpoints transfer at most 6 packets per interval */
+			max_tx = 6 * le16_to_cpu(desc->wMaxPacketSize);
+			bytes = le32_to_cpu(desc->dwBytesPerInterval);
+			if (bytes > max_tx) {
+				dev_notice(ddev, "eUSB2 isoc endpoint with dwBytesPerInterval of %u in config %d interface %d altsetting %d ep 0x%X: setting to %u\n",
+					   bytes, cfgno, inum, asnum,
+					   ep->desc.bEndpointAddress, max_tx);
+				ep->eusb2_isoc_ep_comp.dwBytesPerInterval =
+					cpu_to_le32(max_tx);
+			}
 			return;
 		}
 		if (h->bDescriptorType == USB_DT_ENDPOINT ||
-- 
2.53.0

