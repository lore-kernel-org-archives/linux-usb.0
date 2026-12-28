Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445456;
	b=rh3JtoAFw+R34NFVpIJQLGEXodQr9aA5XRYssQLudCCO6csOuLLdDb0z3aJkC5CO2Csk
	 9QAPtmXTNLu5rndbDn+N+84hpiIsLYHv/KHPzEfd5KnqfeLzH5XAD7GDxmrzldp6SfaCN
	 cSh7VaDimVqMIvtCeHABYXWH81dQXLatG3OtAkufKKle/6Z3FWHRXLx7tZeKL17CHcGlj
	 MnxfNSSf/KFCaIEj9CpuEECepvY/sVc33f+gTq1gG7Ue9U1f3ZeqdnmFKD1c3hjtlQ3Ka
	 RQq59azLgPtJ/NCBAkkCd4S/BDf28rMyd7Ns5h1xWf/NM4d5v1SONa/HYdFjkqIfX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7s7uC6fo0I439l1huyidEqDMiJGe6/R7Q02TZN7gXYE=;
	b=SyjT8ulB+Ozo8oXjxmwtqMjTdo7olJQzvsXuIgkbqq+EM2LThPCl13WyFub6qWAxZVBy
	 Hi147/zcPFIhJVoOP2WpViCAG8YS1tXbKw8uCxXXepdiRJ8ScJGM4Fl5Zv+MTyBBIpb8e
	 BtOr8BTb2y0HwCTO6VZTBqr0hDxSE3YOAVU+60TU9SmSXKSx9e+Wq6gAWezRWp2J4HLZ/
	 GnjaHZpwst+yFO0D+/VaeHnU9Ueg+MvLH2+6gfGElowxaDv+vRBO6Fa3uLo29fS3tg/fY
	 tL9rNX62VAL6yfMDcM6rsf0aqy1yrgqG2r4CwM3EK/En8eNV2ejpnxYaFFhvoUlxGpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SC+S7hQE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D06606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D06606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SC+S7hQE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so6704927eec.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445455; x=1799050255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7s7uC6fo0I439l1huyidEqDMiJGe6/R7Q02TZN7gXYE=;
        b=SC+S7hQEDBMPGxXNrkSyGVkLDU/Styzz3z32YG8NNEwSgYxUZOVI0aY/+8rVmhJLsk
         5BYsaxmoZFgsymQNcFmNCIhnWVt7EFKjPuiykXpJEuV6KhX+9nRHzbVkRSz92cIt762T
         nv0HKnPD0A/M5IFJOXXQnuOwmTCtGoH0M8LSibZjMPfkSKYNQ8/wJh7rOYD21eKh1H3h
         zCEXMXzUiIEx8r1W72+J6kYv/Yn/uToKIe6GAukFf5aFzY5yhGRbKe3+/aQ90/dddXAv
         7YHCeOxcCMSGSineeRfJ7PQcfZ1iUJRbz8V0jhsVSJn7CzkaXwoK/rR6105o6AcC7FoW
         wA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445455; x=1799050255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7s7uC6fo0I439l1huyidEqDMiJGe6/R7Q02TZN7gXYE=;
        b=VK9F5KttZOZokDuYrDDeNj9EhImK4j2T03TZ/SzWBYszZRmuByQZ15vokaKUGqeR4e
         cPZjNu05cKnSlHJ6sCUlQRRkViKqRDkeXtcrq659Eo7p0+4hvkCmFOTWC0deTmAN+eBW
         +cNeCI7UsiTPYHgTJlZB1B3PqjkSPb9V6kyV4+O732FZmi20rDAI6gyOVUs8zbBWaAor
         Cv3KU2faZkWCzTV2VtmaJpb0ooPtEZA+/vORZX7VO+VA4LD0MD06qBY8UtEJZTRkfOXD
         m++CV7+71LLRBDV5h8l99z+97UO0O6i79ngJC9oniYnS70qVI+7ilM45bSwmw5+11dbF
         yjig==
X-Gm-Message-State: AB4q+uGX0/CODEctJY77y74OwGx3/rhfkkIdaLrD0PRE8nu0vZYFbAD9
	2TuPXu8coTtbyGOs99DYM6XwvcckYczrdNv6Fv8Is9UeLDfa2WzGKHSE0LUCWyNkZkk=
X-Gm-Gg: AZFdTZdrylVXY1Gx7MB3pyVcYH2rabfCO+B4evQ9VTLf3rF6fhE68Li4DMaHsipMym2
	UMnn4Y1NjtbcFXWK0XTAHEaDHvovpRe9vx9f+dY2OoOWIwBLHxMpREHVmrnRPa2xYsVYeTir9ir
	XdH1mCcLIQBhNDpWKOC5yPVL+9XOLyTB3dhbpz2VnIxylcLpubzy2r7j0JA00Px0e99MLwNNcm0
	+J7+xlNuvyZtq9+6bvNZDvzOsj6r/3h/BtveGl48pRcPN740N7yoWlQxs3SnYanrcF1MX6ZsFZ3
	xXQ/5udyMMIqoJVzCelYXspPvyVv+PTxvTraDX8J6QZjYSIgXcNRu35nn8vsR4z5m28OtOLtIYd
	qc+wXiAAeOHnGILLadTjOLKNbRNgLi1ZTcyasA8cuvWDbTIpZMOxisD+6m0l7pQ4ypLJqDesn8z
	2JNrI57RZIEBvBJk3i3y3qZ4SIuTZiCWtpWiNxE8f+XaFOy7YSSBDAD6RiHkGWFQj381XQ4oWFw
	XCLq/X/g6rmwGwe1ZWO2g0oi1ohyyZmI1U3bQFDXtSK1qJDVwdLBxXkA1sBFBmvTF5Zc5nvrAkx
	arjm/4/3Xt3lHLorNTz4pdwlXvPHIqgvv5FV7hFe50DnY/eAUq9JJ3tWurH+lLGR+gMigv4d5pz
	Ds9If78Px5cowUaezNVdE0VrO0dik7w==
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr29923376eec.17.1798445455291;
        Mon, 28 Dec 2026 00:10:55 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:15a4:6025:1837:c459])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm33588029eec.13.2026.12.28.00.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:54 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Date: Mon, 28 Dec 2026 13:40:24 +0530
Message-ID: <20261228081024.3703-1-alan241093@gmail.com>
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

Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
is a different part with its own firmware. It uses the VID and PID of the
genuine board (2341:0043).

Its firmware passes data from the host on only after a short packet or
after 1024 bytes. A write whose length is a multiple of 64 bytes gets
stuck until a shorter one follows.

Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
genuine firmware.

This does not help with another bug of the chip: it stops accepting data
when a single write is longer than 1024 bytes by a full packet or more.

Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
writes to the Uno bootloader get 32 of 32 replies in three runs, and none
without this change until a shorter write follows.

Link: https://github.com/iwtga/uno-r3-fake-16u2
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
Changes in v2:
- fix the indentation
- move the entry next to the other SEND_ZERO_PACKET devices

 drivers/usb/class/cdc-acm.c | 3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2071,6 +2071,9 @@
 	.driver_info = IGNORE_DEVICE,
 	},
 
+	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
+	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
+	  .driver_info = SEND_ZERO_PACKET, },
 	{ USB_DEVICE(0x1bc7, 0x0021), /* Telit 3G ACM only composition */
 	.driver_info = SEND_ZERO_PACKET,
 	},
