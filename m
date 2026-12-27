Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406908;
	b=QzRh8f+QCxoxFO0E4Fdo9TenTufq+eeAYfTlyJ8Ldu2AoJEeXw+7Xt6xzF6teiCgubTK
	 vZl0uQtI2DDJFqIRRvLjdDkPE+/CDos+vEfKPWLSyYTzCOTd1ardGIHhTaHM14jTQV1yH
	 NQNMMmJ92z2y0m/yoaOJL1Nyp2/DKtEpurM8OP+7st3vj+nribEha98E9k4kD0HLK2L4G
	 V05ya0yYl6bSfD5MhOz+WC3S6Cz098vKtbpLOTaGx+6jVhJ0rJ7OKRW3nrcKqG6/gg12T
	 q1pKfaFDnywVTcPhlccM7PLQyoDZD/Q99DxfVbZhg6JaxU20u5LBK7Ky/yr059YdcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tia4EOa9yctKAVq+YfoaDAqGFYb807RlUMe+goDYy7Q=;
	b=ZbzgckfFrmL9BVmJIkefh0haBFifZvOT26CwrlWAgnZpbI3TnlTJIzS/nQJ9uKs01m9u
	 asDGL3s6AfxKw1/6ps7LbL0zAK+rJyRsQq2fugLS25fHaLq0fq/rtmG4HHRs68v8xPqRr
	 qLL+lwbs0D3pT4eV8e/v5pYF/JlCbaRU6Y1oZS3v2cq7xfQX73KWen+FI1AY6uhXm5vE8
	 XDRiHUAA9wR01FebOSkPMv/TfY4gYub5h0Zmz8+gM+FyfpYg8WgzhSiTjw41XUwm/x/2M
	 3kzRXWQU37MLWixJd6z+KQnHyrk8kfH2CRZxTrmD/SXIT3fP7TkE8EzlO/+GW9DHIKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhjbtGyp;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B50606A32A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B50606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhjbtGyp
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso8848809eec.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 13:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798406906; x=1799011706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tia4EOa9yctKAVq+YfoaDAqGFYb807RlUMe+goDYy7Q=;
        b=GhjbtGypEZAUgpGIY0n/gHSEHbn52UVfk2EVv4nCpsnnA9GvbDc1V5PvdrUxJcXI0q
         WvIAfe81WUI5a0PyUizfD8IwxRupEyiAkhMqlD/qSwdbb4/9chLJ/OlvvbmntiU4IYD1
         SqRa13mS5uJmES9tpfOV7/0Zs2K3HL+VwtYT5zvD6f++Zd/W7iXSVltav1U037cJmtDn
         72HGagFNgJ6DyyrIS+xDQsFRKc+Tfyds22dW4Zpd84caoEYJ/POryQAtmocyODtG2Gjq
         n76nLSbkydbU3zsVdab97bQKiLZCM0U9Z6ZibkOO5BqbsgoSeHE2wyl+xrx/Dzif2kM9
         L6Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406906; x=1799011706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tia4EOa9yctKAVq+YfoaDAqGFYb807RlUMe+goDYy7Q=;
        b=e/qi8IwwSDnWnQm91SvbKJQcP5wWguFPeAOQ43qvqZ9NCpBEntffeP8b1WDvH77hz8
         1H3ZLWs6+xs1pLPhqKnzS5U5eI9NLBrVE96+fwPp963NPUD9FGgZMIl0v/ukiGQfpk85
         yTADXwKkpaohHW3l7a88zbphQw27Lh/CVsD34LPez9ih7MMoGHUr8sKCXpGtyR0qEICz
         K4Xn0bZIKbPOLd0ldcfcmXab0pxPpZSc6mtOvdpTopfjJusBAD2qR16sNRnxHYAbCPeQ
         ji7Il45V6iXK7WI73in7AqrY2Yu1b4Vq0P7TWUhiZ/gH+WQqurbYRuPWTZ1AoImYHCEf
         fI0Q==
X-Gm-Message-State: AB4q+uHXkDSX9Q/6DnoAtOKZEiwzEbKTf37XrBm1bI1Xe524qplnKbRq
	AgU9nEZxgwfaG7O6tZfTJUFkWCCXnHqFjzy7Ou+yV+4zhcMcH7grz8aC
X-Gm-Gg: AZFdTZdg4lvSkFx2aLjq/k/tTwaRD7O6zlkRex4Kcirk2b7GmOZbwaE60RdJYXCzgTe
	/fnauT0xGxn7YPo2Tf/TaVCYOxlj94P0c+ZRp3llybkUNdhhXts7K+DbaUG9664OxrnWFmwE3vz
	FB33Mf921+zb8G9MLfy1ebp4LN3Zk9pnJaaJttnLWMd5x0ds5L3U2zNiU+xzOvi7yt7yrfZyvwH
	EsvWknE6YAvtD5PpfBlRjdFmga7eYL68euI2OtVCy6WPd/GGklqC61pAEL1kFCHs0ZT+EFDEXF9
	MNNGqtayXwbn0uGBJWjPykXkxQkrGKDxzMV5IS6w/la6zGN7D6T8t78NtwI2o+BvkTeAwdSCMXl
	uWLSn/sVGk8gcuL14LqcYYOPT+ar+dGImDw6N6BgfgDIa8jahplZhVo9beQmgh46+bMKQPCexgt
	KZiJurPGKt+oj5BGdn+ITi2yfsnxe+B3XiDQ1Vn63lKrFdvhLj1svPtAfRKMiGevsSecu3YetMb
	lUvz91AkpgTQhsH724MrYs50Bd/jTmkt1Cw1EBfyn5Q7orK9A5Fr8DZc7b+TFByV75dzZAVUIjd
	GVVIwIV7NbdEI//zZrH0SlLGMftj2sk1GJOLCWVa1CtuvITCAh6nNkALaE1WgllQJNBhQxccE+e
	1CtGngh4rUbcovk+W2YYOASy+Fyzxjg==
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr26468434eec.21.1798406906234;
        Sun, 27 Dec 2026 13:28:26 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:228a:43c4:3cad:b7aa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm34097897eec.22.2026.12.27.13.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:28:25 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Date: Mon, 28 Dec 2026 02:58:08 +0530
Message-ID: <20261227212808.836130-1-alan241093@gmail.com>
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
genuine firmware. The entry has to be above the generic ACM entries,
because the first match is used.

This does not help with another bug of the chip: it stops accepting data
when a single write is longer than 1024 bytes by a full packet or more.

Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
writes to the Uno bootloader get 32 of 32 replies in three runs, and none
without this change until a shorter write follows.

Link: https://github.com/iwtga/uno-r3-fake-16u2
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2093,6 +2093,11 @@
 	{ USB_DEVICE_INTERFACE_CLASS(0x17ef, 0x6161, USB_CLASS_COMM),
 	  .driver_info = VENDOR_CLASS_DATA_IFACE | ALWAYS_POLL_CTRL },
 
+	/* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevice 0.01) */
+	{ USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
+	.driver_info = SEND_ZERO_PACKET,
+	},
+
 	/* control interfaces without any protocol set */
 	{ USB_INTERFACE_INFO(USB_CLASS_COMM, USB_CDC_SUBCLASS_ACM,
 		USB_CDC_PROTO_NONE) },
