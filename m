Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796448576;
	b=fLra5zJvpJUoy3DWamngRZae2eFzDvVkMhV0LtvFEawq0bFmSxxpB50ccAr5QIE47YWx
	 cLDRM4xTd6KJRrT3vFSM9V6cSOUkhQNtWnaOg9nIWZMHYmRW8vX1HQjGG4OkZffWErbhq
	 0gDXO2bEW+UCAlKb6j9vQUdC1FttlPg879Jh1pcPazfYj9Dy6CAN/mfuitHxPDm5E8+5s
	 +4ax8JlPEmH4zUmogLJt3ZnIGmgYioFA1zSOpJQTh4Kr1hHIF8QxL5tb7cremylZn15Tj
	 sqMCboBKA2sx9o3IAk46avP6zxShy1c77hEMa3rFzIyCa85OAZbe/X81IF9YMv1sa8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
	b=gbe3zcqFmGdWyyD+rl67CWdU7NoGGPwZR0xFQpOHB2Y2fbSdbS1/8MRoblAh19HERTyu
	 KWAgzmCSAiXbud6torai8ExuqXxX6VR9IvIZe+nSeXf9pCROMxsKH2k+F/7+mYEgJ6QpT
	 bkVhqpbLgwrX0kDHU9KfIzt/yMaQsrkuqCzFpwM4zDpn8XnDRNrDIUu4r4pxiudRY0n12
	 8tgzm0Z7Zg4Gfe8WtIArAjyP7cYbAu6bZJLSG0rQc1A/PwCCdjlYZF8pcw5ur8IIu4pow
	 SMuMk+5f2SvYTWlzkeBny6j6YiCk3nbNVG062LDd8ESSQzgk6kVDVg39KO+cGzqFESw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weHuv0ZB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C6B606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 05:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C6B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weHuv0ZB
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d556c05dso30938736d6.0
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 21:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796448575; cv=none;
        d=google.com; s=arc-20260327;
        b=W1IyLvW2Il0Oo0Qq0ojks40PORsbJgv/s1Ezv3G7qvV0JNPHqjt+ADqjNotjw0Mw3i
         j2NMAMFj94o9oMxjoNTAtfuMPxUiE6dM1/Fq9tkK0qTxkhUsdmfHiypppewx2FEsKuDb
         YB5yAWl//NciE6UfJkSH4twsGLoCrUUdKbln+w7DPCMzvykoReG5L9dgNHkdsx4IbOpz
         Z7Bfy15nppB4xZnEsmOtxrXDjmCNhwl3JzfYvIs/8uggyDGmt7ulVx9gcL7wdoxTEHo8
         HA9SA6IDZ8G3uuk5uZ1TDsjzzOH/eQeTD3F9nJmFHllO19yDsaEe2AVib34a0xyfB3W3
         7s4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
        fh=7Hn2cXL25EdNEUnAzrgWsoVjFGiVTQvURWVgLWnZns0=;
        b=N+8RBKwAuTg0mrOLDakKuDSRCa2Om0KTZtRrFUGfVCo6S2PYYtOD0FbdSlgxm2InvC
         goBonfOpsZBO5PjWEz5xGfRaMKcLlAXqiCRUT9/OFIPevJTQ+EQyF/8Md5fhXQu7n1Wj
         r1to6z7r8F/iaIfYRq6okEbD1GXY+WXnrSATRMnj9hAZjwPDZo5Ltq+nK8BjsUSMbUvM
         eo2+x+Rph0O8kwA5c4dm1afMlXjtNSOJU3fNGaz5fkOPF8AuKsN2nQQ/FLwne8z6Lg1G
         XXKdUOZawAMas8ISCEm7315mn5rnJ7E5FlQ/+ae1wHC2lpZtGbalsEx4ooK0d+7Zk/i2
         OJxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796448575; x=1797053375; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
        b=weHuv0ZBjNtb1o3HAL1s0rlzJO7tOr7SfNMxPTfWPpDlBeCfJ++Idp6q4RD6zaAO0P
         5AbuPo4ODy2qAmTernaAdTwCJkygo94l74HVu+x1Tqhs0nUpebxocYM5AtflwU7duvjZ
         gMJl4wXmOqRl9rjzrgbIIXXn+oY1o8OvdZJPaOzWmodswkI7nW0H1BS8/MFFpixFpg1W
         eZluAmtU5xLW4a9ww3/mgTjltssTeKERYiKhPiDWGDGNT4lF8AADB/ovYszM9DVhDvxD
         619Qal9pPlhNvKnVLLjBjyBgt6LUjFBFAVdEgpacGvHHf+C7McI+wsmg9ciB7Pq/gtch
         2kRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796448575; x=1797053375;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gvxVy/kR37Ad6F2eS9dELiObH87yr1xzvqP4PGlHNiE=;
        b=yaH1sZCsXRDBAgw6yE2pjN9XX2O2yw7Hygzm2Zkw9I0DwRoqzzmX26SKrZX2eTDe/M
         2lWCVRyx9ukhcB0F7G2gn42dwiM9CaZQ4H2KPOr0XfgBM8yKoH14v+m54No1yj+/RkPB
         J7W/HCSOPzDXus9wxrjA6rTtUVlz7hktjT+msL7IsnLkNQTx1GLy8aPfptporCePg1Hm
         L/qtGLOMeCUbFLWAl76dZxAxGQR5vfO5oivkxYOs1nBWIETaTYvYWZSAlLeSO1Q69mMm
         GxF5MYHE/Q/DM7TB8Esv33m5ulDht/46ELq0Q0A3ahA56Kzy+ksxnBY1aKvPKFVvEKB3
         Oanw==
X-Gm-Message-State: AB4q+uFafdLFqX+++0gB7LW4lEfVlYi///7CnLFSaAlIasjIgZbJ2ico
	ePBBHCt0+h/dbCZTuHyO6c2G7Bv4/Xy6kiPFFXTi+KnILoFDm9aA/6HY3Ptnvn3P9gKmoZ5uddp
	/akK67eCfIKylxDFTJLWL0G6V37LDR/w=
X-Gm-Gg: AZFdTZdo97g95PezDMLjrLSLk4YuxBeHRzhtAFsphyLxGeLgO9znnFy99a8/Iomo2nn
	kXS8RDLIT6lrRExbRDSJ44iftQECM9R9dV2L2h3eyjFqUj0CcQ041dPLJlflCy/yU4qI242+F+d
	errJaoh6Gp+oSXar35qxOcLDrKVUl2pwaQIlVe5a7p8DLOkDAI3p2dwtgMv+ELJYr9myhFY7C9Q
	1dtWvpwmp/SoxObElFmxSyEgC3Bwu8beaYFwoSOx679pVWEkUDLZzASKyy2ppZUs7iRZqAeGiE3
	dJARTF3dRY7phMrXMvBRJIC93Cv+6QLRbzYLQkbku3iz4yiUNiNxBl9NVKwkfZyv5p0pNubIVMC
	5il24rIeDpRpajiiFV6gIOgnvCmuuF2XBVng=
X-Received: by 2002:a05:6214:4108:b0:920:f523:a79d with SMTP id
 6a1803df08f44-921e24683abmr61338106d6.12.1796448574782; Fri, 04 Dec 2026
 21:29:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 21:29:34 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 21:29:10 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Tasos Kozis <tasoskozis@gmail.com>
Date: Fri, 4 Dec 2026 21:29:34 -0800
X-Gm-Features: Aa3M54pBxECXCLs8J2aAYBBpbV--qOM4jzt_vRRDjdie6WpN8vcY9RL8-Pq8OBk
Message-ID: <CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com>
Subject: [BUG] Raspberry Pi 4: recurring CH340G bulk-IN STALL (-EPIPE) and RX
 stops on 6.18.65
To: johan@kernel.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am reporting a recurring USB serial receive failure on a Raspberry
Pi 4 running Raspberry Pi OS (kernel 6.18.65+rpt-rpi-v8), with a
CH340G (1a86:7523, ch341 driver, 115200 baud, 8N1), behind the
internal VIA USB hub (VL805 firmware 000138c0).

On 2026-12-05 at 01:57:42 (UTC+02:00), the kernel reported:
ch341-uart ttyUSB0: usb_serial_generic_read_bulk_callback - urb stopped: -32

The xHCI trace shows two consecutive Transfer Events with status
'Stall Error', slot 2, ep 5, followed by Reset Endpoint events for
Bulk IN. usbmon recorded endpoint 0x82, status -32 (EPIPE). The
receive stream recovers after restarting the userspace serial bridge,
but the error recurs at irregular intervals.

Replacing a PL2303 adapter with the CH340G, updating the kernel from
6.18.60 to 6.18.65 and moving to another physical USB port did not
eliminate the failures. USB autosuspend is disabled for the adapter.
No Raspberry Pi undervoltage was recorded, and the ESP32 continued
running through an earlier incident. Electrical transients have not
been ruled out.

The symptoms appear related to raspberrypi/linux issues #5211 and
#2406 and the proposed generic bulk-IN stall recovery patch v2 (1
September 2026):
https://lists.openwall.net/linux-kernel/2026/09/01/481

Could you please investigate the recurring STALL and the generic USB
serial RX recovery behavior after -EPIPE, advise whether an upstream
fix is being developed, and consider a stable backport when a safe fix
is available? I understand that the original cause of the STALL has
not yet been established and that the recovery patch has an
outstanding synchronization concern.

The serial link is part of a heating monitoring system, so a supported
fix would be preferable to an experimental kernel module.

Thank you.
