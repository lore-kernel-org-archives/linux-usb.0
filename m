Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373801;
	b=x0PIXM6SL/jD7CN2Gg8I+HKx6h3TkFYUz7oZ4anFUK1/rQZplAoziheW5e7To1ZGaQ6L
	 u/DlFWYIJ6g3/dWCZN3n+kHIPHVU6HVEU3IzlHvnw/UTa0yQ9gvi8OJbDGo2g65DFNcM8
	 ZGYp1/6KlT5+sPIXvpCwoINLa03OdTT6oHFkEi4eQf3S11GK+MYUqpwfzzPWl/Nt5usyV
	 FtLf/wKxfdr+9UHGX1wiY2duxCVFcn24tyJucmjAdNNNWB+iezwy7+QHzsGasQbGA6W8j
	 1ThqKh+Hgii3qxWfmf8wHo61WW6xEVHRJ0OPoF8we2oFguS+HBpdXSLR5qw6a4TUJjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MyUtuQo8MUV4ylaZfWAno8jxn8eOsMagjuI1G6gat0A=;
	b=VVg7Uj9OFSoVJjz86M7NDWcSccdaUE1hjpshXHE/jBbqbWNnoCKadpiwBwf7E5RJYpPy
	 0oFcJEZ4QZ0t0sjeK1lvWfsLGtDbQviaxuxo/r45LyaZmKzlnrobtpV24XgKoq8K52/G2
	 h60MPDi5j9H2nfXIU4Q4JM3AHDg5rJTnfkC+x92WfLaqXWZI62fZwwzWL6yKZDztt4D1i
	 qR2tx7rADRGfXFi91uhlk+KATRpXbA4QYD+JaaZeGsX6sPHS8YQzyLJGVYanfKYcszIo1
	 jTrl41PP0Rh4s9IWmG7qIXvf2/PLUEggdklYto5fK/+DQJ/a5JwhdMIfOX9ix1DxuYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQOsEcvs;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F13F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 22:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F13F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQOsEcvs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12427525e9.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373800; x=1797978600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MyUtuQo8MUV4ylaZfWAno8jxn8eOsMagjuI1G6gat0A=;
        b=DQOsEcvsOab2lkAxuMOw8SMWK1AiqJcNVW5g35S18C6Wl+dTozxTdJuZWjRz9AjsaL
         7aEvapL0JQUFF8l4lTYl7IG67EXkSzi19pyF5l501iHqAU0pUnfmlACpRRCHDr7gLqpp
         O8DTPhq5+aPYpf8E+qqYQdmVBp6FcdXd262nQ03RQgN2oGuvA5C2kirEcBg8Uosc8Dte
         /+FFCtSjBf4CIx4DjXSFGU0RnpRQVUyrN7/qWZmKr2eGQjfJuOjV7fobUYVWSt248GWf
         5lLXRS6KMptI1tm6OyNa0iXfNYyz1yOn75CY4x/ilTPcnYP11AMMbWPSnW4qGUmlPoiI
         Bu9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373800; x=1797978600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MyUtuQo8MUV4ylaZfWAno8jxn8eOsMagjuI1G6gat0A=;
        b=kDdsEpyRQLdygvXpHEQL/sQpm4C4ZCturdV2MNu7uWJZE1TfjKU6g32o3/0C7G+vZW
         qnZ9g9flOpeNv8ID0Aikz0CmZ1qwTyhxb4ObgkNzYVgiTpdJCedC+2msQywFhRNHdQGU
         hBnNYfX5DBozsKHZoGWxRo+ZABLALbTOrNBdd1ZUJ7XX5HFt4Ck1s2Zwxc6ymUmfTcSM
         r7kxKt+uLgCL9vjVGLwWv5xQzMidrlRvbU9l40SWGi/k/3N5wEnwgnE2KlQr6UKdxh8V
         +zn3byEaMpbpaziCfHR5CfsA9XPRUP7TQtKFCAd7oQnb6N5a8+2cBSCMycaI1FAo58H1
         FFuw==
X-Gm-Message-State: AB4q+uGmqFyvPbgG9ZvC3bQvq43/6C/p/1I7kPJfICuqRLYkMQEj/rX+
	DT3WN5/7KmjiQ6+IFm7ZSdQLAmtPctBG5YIhdtd0DuBEb6NXKPuX+hYlpXYvhrdcNJx7iQ==
X-Gm-Gg: AZFdTZd9intmWKmh2p1Di2+ff0S2yGhiQGZAsEWfmWUJGs1dsA57Gcs5VLrhmh0woRh
	Ihb9R/6+kBeqGwZQaWAD1P4s6LAelOFnE8iB1SW112jJtXspJ1dp9ysbd8kG2qz2p7ydHaXzkOb
	BAWHKbhI41zL/prUHW+cl2NjdLuRwkeKppFG5gO3Lf68q/4ZcpuQmDKhqHTD6etGosDIR/lnr91
	VU9xg5wXwnKtqWAiTFMN5cp8xDPhDN5svQ2BI0LExs/GsYDcCO5Bwvpapk93jx2QsjWMOqC2j0g
	FUlz1u24kHlWu7bQp6Ov8tIjPcM/1a8mLKhVuMBzuPUA0q9gfsEVyUNSKkxR4Do51/PQX6WXiQb
	lsc1WJbWkBcnrPL2PC9HdoxiKdVx+ge1gCvZi8TYOp9KirwnnIg5m84IhuWYk7Cgu+r1HNktfeh
	2Y6uFKvAopl1PTN1rHUH+8+eFcm9rtJ37am+hznGNbPZTJC1OLSFKmNQDSk1XCm9uqCtgJtxvzb
	aT2Y1VaOLpKA1Z0PbOdGA04VKrBgF43BPbQ0Tyjm39Q/bMHvquN8mi2bKGr4Y1l9b+0Y4IWzlF1
	erQqifeTFPcGO2eyxr9UqDC6e9xEGPjHIykW1HXGjM+dUU0=
X-Received: by 2002:a05:600c:3ba2:b0:4bc:3a74:5cde with SMTP id 5b1f17b1804b1-4bd936c5e69mr5845285e9.32.1797373799647;
        Tue, 15 Dec 2026 14:29:59 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a81:601:9300:94d0:494c:15a4:f693])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm69091865e9.10.2026.12.15.14.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:29:59 -0800 (PST)
From: Javi DCR <jdcr977@gmail.com>
To: linux-usb@vger.kernel.org
Cc: johan@kernel.org
Subject: [PATCH] USB: serial: cp210x: add Harley-Davidson Super Tuner ID
Date: Tue, 15 Dec 2026 23:29:37 +0100
Message-ID: <20261215222937.570274-1-jdcr977@gmail.com>
X-Mailer: git-send-email 2.43.0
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
Pro Super Tuner and Street Tuner software.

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

Signed-off-by: Javi DCR <jdcr977@gmail.com>
---
 drivers/usb/serial/cp210x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/cp210x.c b/drivers/usb/serial/cp210x.c
index c3f9add98..46d3bb70b 100644
--- a/drivers/usb/serial/cp210x.c
+++ b/drivers/usb/serial/cp210x.c
@@ -256,6 +256,7 @@ static const struct usb_device_id id_table[] = {
 	{ USB_DEVICE(0x3195, 0xF281) }, /* Link Instruments MSO-28 */
 	{ USB_DEVICE(0x3923, 0x7A0B) }, /* National Instruments USB Serial Console */
 	{ USB_DEVICE(0x413C, 0x9500) }, /* DW700 GPS USB interface */
+	{ USB_DEVICE(0x125E, 0x1802) }, /* Harley-Davidson Super Tuner */
 	{ } /* Terminating Entry */
 };
 
-- 
2.43.0

