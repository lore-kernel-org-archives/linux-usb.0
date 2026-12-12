Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064037;
	b=3pRjCX+wSZ9JP6UVxlKLwUZVywL//ke06Iu2Y1GwPl5X3mVrHQG8WD1HviaZbU3FrItU
	 rW6BYHdUEHvAz3YN5ZdmzfVpp8cyrf/ZTL7LytmHRkPAAh0LiAt3vIrtZyvEpDSbS5MPw
	 WfFYJPfHaUsk72aR2O9cnPtBgn/fHqH3EQuPsTvFz3YjXY4kRph3xRNOeLWqXSZj4VUF6
	 JaGdm5cn5qp/EoynY4BxckVTiOEiQriB+z+MQcIVaEIIfgSf4E1Uw+nLSpCSr+JDm2vI+
	 aTN+Uy9wpeB2XiaUEYR9BQmLCGcOqug6PiayGPTb1MiK/gJXiDyp9Zb+Fm0uecxxxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+wQWYDK05YvGb5yy95JRZYFZqAXC2Eh64cbyFMHnhk=;
	b=3KJQcxAyoeqcVJ6w26d7Hda8sQBHRFZc+/Lj0clAidWESzWxBAVT1+GXxuW8p7hZmJTw
	 Id0bW2gWRth+uqd0mT1MnpENRk1wVdZYRTgfi1+BdtWeFdtqkt57zu/4V5DDoSCC5LHd5
	 jipa3YxWblL6qTJr1klLQetARGHQalLSbglvgp8cB5oXLKjef8xb1P+EDyH2NmS7gMc3S
	 t+3OrZ03r8rPQjZx6zRMYDCabB5p4zln2KTMbcnJcXGJFsIGpkxCv5/VJT+gpTruG8VGp
	 GPImBHa/Kq2zJ6rKFE5ssiqisGC7zeHamrvhGV0YQ9jf3kD17+D5eNRqGGI3dn57+yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=tA3qD0pg;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272B8606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=tA3qD0pg
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A58C13F60F
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797064035;
	bh=v+wQWYDK05YvGb5yy95JRZYFZqAXC2Eh64cbyFMHnhk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=tA3qD0pgKXTnC8B9KOdlnk+IrgTJvIqyr+MgypJ9hcgL09Q9SqT13Zed8r1ROk5W4
	 jF/XgmJj355wWuMlUH/5oGmYGyuxY2a6J9K3yYCWOB8zYzazOY1oO3RoESpLg1LtkU
	 H9cchrSOeWmZTz2/PUsgyGVi7iTBxsGzwjsYmEsuV60K4rJPgB+6XS4MM56NAekZav
	 vjZmTHydplXq9vO3V+fPH+Sy+nfbJe4M/nbmKc8aTa7dJ6BQ9pXFi8cGLptAJE+xXU
	 KPqRcegT3LQxX5QnpHhYYJQOsA7Jzi3oG4LEGyZzD0PYyxsv+sxkL8Sy+m73QJERtB
	 sDmdd84DA26NKOZK3l0osxxoa5xelQTNJYpqbxQhH90Bgl5X5yBHCLZYX8kJeUpMWS
	 PWLciwdRIGNhUywxLKxP5qikp7QxvoZrWfq/+hfJi/cz3ZXxtZqyUaFc1hU5S0dtJ2
	 C1m9nvGR+2C18RS2Qq7GRc0dTl28g6Miunnc6o/txAjnY1vmuDsP7VxgzgEDE8BW+f
	 6A2BBKeWU5rIBkb3TUo396pZzO8ILumpa1UtSLf1PMezCuchZjDOMprZ9B9N2L6L15
	 hH+4Tu7wOENreGBKDzj8GQKojRBg15GYm2Mqm0gve2xXLxlTHI2CGQPmGTNlVrKb9Z
	 VlneCWbUD0e4Ets/h+b9tNqY=
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so2304680a91.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 00:27:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064034; x=1797668834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+wQWYDK05YvGb5yy95JRZYFZqAXC2Eh64cbyFMHnhk=;
        b=gpsOqMs212yQjdbbKoIPRtjBykVM/SFv7dv4aj+42RINvE2gBv2Qzo5VfkKyVKo3lM
         1k3x0ah1JINsGBX4DAxObFOD9eQKUSKOr3+QpEroMTaBQq8940wuV1laR6Ac7ggk0KE+
         fSW+VzRqVUNXlq9qc+s39/hJtb/3zdDOBJQaT3MFTMFme768vXNg7AcxCHfsna5dbmY3
         AQKjIBa88RIk8xoVbj++tpYdy0mxi3WvT8oIcoPBK1lttN4xmBj26biFUJ7sf4dLzaqG
         VOeBz2ZlF6uoGeiLzlGANkFVWYvA1PKSDwvRpONPKq9mVG/fY1KFc5UAlqWZh7AfpCmk
         xvBg==
X-Forwarded-Encrypted: i=1; AL+hErGsAHwypwQH1zga2K7MnnWiVbNZQtV6T9ksS7S85imMDe0uZkei9KMJB6oCaKNLl9T53Xj7kjPoxIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6+3z3YONOJnylsQRYsj49tXolHcxcko4lpGIRcpp5TRbstW4+
	cFmZ5ghnjaQQRrs0Y2ZS07uOv7afkb8uCVUPoAOM4pKnmBAsAp9B5c9n40BeYPS6X+K4USm3D7t
	MZ0IzmpnN3U3cdJXCafCTMgxdkbpV56tovPG5UXfjEsz7GiGTxy+8UVuocggc8zFXkrm/MXawdG
	qRnQ==
X-Gm-Gg: AZFdTZf/zQh5P4Cw6UxFGQrqY06Wi50u6hASSNwMEw6mJ6A7kz8S4yZbRlz3fS8Os72
	r3OxBocJLxXO5/bEfM1eS0HbDz/J2sdDDL5pp9jJUGSXjb6WAIO/s0a6ffRfVJW8HHiwnE4BBsA
	wy/RyAzjR9HGC0y/OQxVhRxD+8cZ8pgxevuUySSMVzwTagvgW3QnTfqQkYXbcUBa+xghTjv2W53
	o0LcYx2AgdZClPxsWJl74mEtdx5kRUCZqiXmGcGhlPp08Bgi1p3bTD8c0gIgYKTBSDkM2B8pxY5
	/frtjnKAUAoPnIMgPCpKaFpK9HkPS94FAQbHnAfOhwVmqIHkXhHr9USUk1wwvocVjXo2G/jX/a9
	nQc75N0LUb9KcajPc5E9IAISjdIymqSDg1awe9C66CrjSijekhGvSeWh0Gdl9tnzP7u5bcGxXzq
	bV/BCoCBTmhOxqqtgK6+Ewwcqe+8EY+0aLdlBG/lilGgheBiEeWHEcBuIBTjqaHOYu478=
X-Received: by 2002:a17:90b:17cd:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b8ea027207mr187721a91.53.1797064034083;
        Sat, 12 Dec 2026 00:27:14 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b8ea027207mr187707a91.53.1797064033663;
        Sat, 12 Dec 2026 00:27:13 -0800 (PST)
Received: from resolute-linux.lxd (2001-b011-3808-be6e-a6cc-3bfc-3120-23b9.dynamic-ip6.hinet.net. [2001:b011:3808:be6e:a6cc:3bfc:3120:23b9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm7434131a91.10.2026.12.12.00.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:27:13 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Kannappan R <r.kannappan@intel.com>,
	Amardeep Rai <amardeep.rai@intel.com>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Aristo Chen <aristo.chen@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: core: ignore invalid eUSB2 isoc endpoint companion descriptors
Date: Sat, 12 Dec 2026 08:23:03 +0000
Message-ID: <20261212082304.238297-2-aristo.chen@canonical.com>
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

A high speed device with bcdUSB 0x0220 can have isochronous IN
endpoints with a wMaxPacketSize of 0. The real packet size and the
bytes per interval are then in an eUSB2 isochronous endpoint companion
descriptor. usb_parse_eusb2_isoc_endpoint_companion() copies the first
descriptor of that type without checking it.

The length is not checked. A descriptor with a bLength below 8 is
still copied as 8 bytes. The copy stays inside the buffer of the
configuration descriptor, but the values then come from the bytes that
follow the short descriptor.

The packet size is not checked either. Once a companion is stored,
usb_submit_urb() no longer rejects URBs for this endpoint because of
its packet size of 0, and xHCI takes the packet size from the
companion. If that is 0 too, xhci_queue_isoc_tx() divides the length
of each isochronous packet by zero, with the xhci lock held.

xHCI only accepts such an endpoint if the controller has the Double
Isochronous IN Bandwidth capability (HCC2_EUSB2_DIC), so only hosts
with such a controller can be affected.

Ignore a companion that is too short or that has a packet size of 0,
and print a notice. The endpoint is then an ordinary endpoint with a
packet size of 0, and usb_submit_urb() rejects URBs for it. The other
alternate settings of the device still work.

I do not have such a device or controller. I tested with a KUnit test
under User Mode Linux that is not part of this patch. A small gadget
driver on dummy_hcd returns the descriptors of such a device. Without
this patch, USB core uses a companion with a packet size of 0 and one
with a bLength of 2, and usb_submit_urb() accepts an isochronous URB
for the endpoint. With this patch, both are ignored and the URB is
rejected with -EMSGSIZE. A valid companion is used as before.

dummy_hcd does not use the packet size of the companion, so the test
does not reach the division. That part comes from reading the xHCI
code. I do not know if a real controller accepts an endpoint with a
packet size of 0.

The bug was found by an AI code review. This patch and the test were
written with an AI coding assistant.

Fixes: c749f058b437 ("USB: core: Add eUSB2 descriptor and parsing in USB core")
Cc: stable@vger.kernel.org
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 drivers/usb/core/config.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/config.c b/drivers/usb/core/config.c
index 0e79b7f8a73d..d982b77015ad 100644
--- a/drivers/usb/core/config.c
+++ b/drivers/usb/core/config.c
@@ -79,6 +79,12 @@ static void usb_parse_eusb2_isoc_endpoint_companion(struct device *ddev,
 
 		if (h->bDescriptorType == USB_DT_EUSB2_ISOC_ENDPOINT_COMP) {
 			desc = (struct usb_eusb2_isoc_ep_comp_descriptor *)buffer;
+			if (h->bLength < USB_DT_EUSB2_ISOC_EP_COMP_SIZE ||
+			    !le16_to_cpu(desc->wMaxPacketSize)) {
+				dev_notice(ddev, "Invalid eUSB2 isoc ep 0x%X companion for config %d interface %d altsetting %d\n",
+					   ep->desc.bEndpointAddress, cfgno, inum, asnum);
+				return;
+			}
 			ep->eusb2_isoc_ep_comp = *desc;
 			return;
 		}
-- 
2.53.0

