Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996794;
	b=v3lIBIzjXAyG+ukuHuYVr5vujbFsq+G/K5OL8f7XGrz5pGnqcy+YkqgbBMyq5Mg6pfE9
	 qGaPYUQ2c/0m6aspRAbakxYHUk0ws3bPTtviWoZOPUTYVgJ7DMsqqs54W0d/1fenvN7BX
	 Xi+OLIB1skXHieaIisFAJEUl/t4/972uewmiYOA1sgBa2P/77Z2V5k9ZXDX0Q5LekbjJs
	 rx9uvCX2NtzxZ4XRSppWVjC35jbhZEdZ/6UL+tz7D+F47pr25eoN/ZlF/Nlk3n0Pv/71r
	 hlqJinPYugPSy2GxeyZl6Qq9Tp3bLFHK7uvfBLceYOapVguk7tKn6fd1StBKMeCc9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=6WnwZJTD1reywLB0To3Rivkvxs0ED8j9gbW6Ah1n2mY=;
	b=3fqkvw+X8l0WuGTc0LNVbookL5JlJUjm3nhdpznhKKEUghbDiMOB69Kb0B7qftxPcmR5
	 MKY2N+/Lbm3If2CTUIHaGJGPMsGQjcFOJ5UOl/PHuDlBXraP3feIKjdLn83KKBtoBUlaN
	 l8HDf6N8sFtqGTOHfUEZmqMrGHuOikVusXvJT+i2428C2Zj+jH8uVfDhbXTwmsK1HWpui
	 FqHmVudQi9sQ5gjrtFs9CaTGQyZGyikObUtoPpyQeFNs3qd02qXQydrdmwo4c73Fj6jfQ
	 6tmTwM4Pdly/Ab/awEddQ3Oip5pIHRG6toOEZ/u4Y21+3etAitEG7359q2wpbNgFyeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kCcFKJib;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EF760A2637
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EF760A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kCcFKJib
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804fb82ddeso1510017b6e.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797996793; x=1798601593; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WnwZJTD1reywLB0To3Rivkvxs0ED8j9gbW6Ah1n2mY=;
        b=kCcFKJibTeexL8gdRgGlv0rutZ3ZxjefBVxE/Wd+XBXty1+8EC9tgvo1hsRNaNVC1L
         dC0OSJ6+eigolnrBmnac9hLZZLu4iU/As4antJslsa26g+oQknWstJXqoRje0Jy5LOl7
         G/PNi6r7hyJQpRKfVrJcwng4XWj0ca5yW6afajzabp+Ftc1J6+zpJGRTao9E+KhGcFZF
         JuccACxZqjjKxZJrWC62weAN4LIazjtD8DqbJOJxfRKAXzbgokZ+Gevw3B2GaCw/UCbT
         WfeHowiuh2cj4olx5sFhDJd2SaBG8k4eX48Fu/RQP758kADloclKbJRjbyRjH+JQ7G/9
         fM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996793; x=1798601593;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6WnwZJTD1reywLB0To3Rivkvxs0ED8j9gbW6Ah1n2mY=;
        b=yKq6o7I/WyiDTawZJHA3VBDywn8WB1AEjO3rdugETQRyjTxjvzt8tW92s2NzzmNnGp
         AlP/tdKYvh0ddUtj74C27wPdPB1eHN6RFYg5NFN+pPyUTHURutwIuSnnfdvQNWMQFXLR
         wGKc9Kr/RDFCxpbaiIdIUrvi1sie7VW3MDDQ+0zLH8gavoLYTDf0JUNkyR9FCwo0ivsA
         LyPXhs3+2/pRmfEzKbe9EbgE8MTwvWCOM9i3MQZH0cT1MkdGke1iibjfJ8iFiLV178/2
         sn6NdpxHlYMTo+p9mvcH3vY7r9Wo/EAHzJJ+t8vFMSf8oD1mhlxvLLT9EEF+v8I0V8zU
         dkew==
X-Gm-Message-State: AB4q+uF6ET+JPWF4RCQyGGWlcJLtcNuLPXUZGv252MH7Uk5dKfkGrji/
	C2J6lPcqFANRDu1/fXJqyQxCcCsRNTQLHWbKEyXl9QAl1jQ2I9sSNEJECVC6kA7VsNhA1oc6c00
	hFpSX6FkU0mZZ2zQ99c/wee1TFvrGXNTQrQ0BQQZJ1JycXeR9FB0iTp8IHkDqnmNz2GAOIXQXlV
	nmygkb7AOCF5308zuvUDB0Oh9R5BKKi/66+J1IKQsxcRCONRKac2J5WY7W+MmfBLjTsuj7AdIr
X-Received: from iltq1.prod.google.com ([2002:a05:6e02:961:b0:555:74d:e3c7])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f05:b0:567:e971:200c with SMTP id 5614622812f47-589a334ebbemr3458068b6e.41.1797996792233;
 Tue, 22 Dec 2026 19:33:12 -0800 (PST)
Date: Wed, 23 Dec 2026 03:33:11 +0000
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
Message-ID: <20261223033311.4106362-1-zhenwenliang@google.com>
Subject: [PATCH] usb: cdc-wdm: do not let a blocked write() stall disconnect
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Oliver Neukum <oneukum@suse.com>
Content-Type: text/plain; charset="UTF-8"

A blocking write() waits for the previous command to complete while
holding desc->wlock, and checks only WDM_IN_USE. wdm_disconnect() sets
WDM_DISCONNECTING and wakes desc->wait, but then blocks on desc->wlock
until the device completes the earlier command or the writer is
signalled, so unbinding a device that stops answering hangs.

Commit 1426bd2c9f7e ("USB: cdc-wdm: fix race between write and
disconnect due to flag abuse") stopped clearing WDM_IN_USE on
disconnect and made flush() stop on WDM_DISCONNECTING, but left
write() unchanged. Do the same in write(); the writer then returns
-ENODEV.

Reproduced on next-20261210 with a raw_gadget CDC DMM device on
dummy_hcd that never takes the data stage of SEND_ENCAPSULATED_COMMAND:
a sysfs unbind during a blocked write() hung in wdm_disconnect() in 11
of 11 runs; with this patch it completes (7 of 7). Not tested on
hardware.

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 1426bd2c9f7e ("USB: cdc-wdm: fix race between write and disconnect due to flag abuse")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/class/cdc-wdm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 1745d9f51a1c..02fe7a491fbb 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -417,8 +417,9 @@ static ssize_t wdm_write
 	}
 
 	if (!(file->f_flags & O_NONBLOCK))
-		r = wait_event_interruptible(desc->wait, !test_bit(WDM_IN_USE,
-								&desc->flags));
+		r = wait_event_interruptible(desc->wait,
+				!test_bit(WDM_IN_USE, &desc->flags) ||
+				test_bit(WDM_DISCONNECTING, &desc->flags));
 	else
 		if (test_bit(WDM_IN_USE, &desc->flags))
 			r = -EAGAIN;
-- 
2.98.0.rc2.307.g244b56dba8-goog

