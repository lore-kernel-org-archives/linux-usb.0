Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519021;
	b=ABk9cOds5/Boh9hOmS0x1KbH4Z1q/y+KyE64nxfLgnlnJHuL5o65fqPH6114XiLib5h+
	 1uoYnmpQTAzhwLYcLdd2O9b6QkJdRLjQBh7YcqTrJcTgayU7QOz2lTjrdzuXgKvC0AHYI
	 fUzlk5c5FJ5NEHMD9BQGkB6jxCNIkDenN67rbwSnCXCwT424EWsMaPRwmzXrNwSZIuHME
	 zR3L1sKgPdhd3ufiiDyUyrzKL7yaPJtZzQfGk8r8K7771tkVty4qPAEpt0u+dJx6Yetc2
	 37ZUAiNbPL328US467ynQmvEWmJUgdkionWRglR+giDqSuovjOm5WZEyZGuVVj1l26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
	b=TMv/OtR03TiFyOe1xdTT96TIULG4/trZ6QbajU+J6eS8OAgtpEUpu1wundDXPBf4nsmw
	 70RFN2Bk1grCieT7R7T+PNyCBZvJgW9NJEu+TSrZg5xDXGEW9/RJi4AfPhc7yV2eWrS1U
	 5BnJZOi0HO+Ne9xq5bNcnYxx2YIyTFHu3u2VnT1HHHL/OOyuF7yv7UPnf7VIjf+euYhF8
	 q93/+ISELcfQ11EEIbk4hLEhx3wFXvs5wYjJFH7+eUio1F/+vZvNTFyYfzLhTPyM8/2h3
	 eNrmksWEfuluz21PLZpVIwQH4CgKsjQNdOHLMFdF+yejsBeyrspZlFg1xWi9ZTHosCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBATurrb;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E38E606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 14:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E38E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBATurrb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1032683eec.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519019; x=1798123819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
        b=kBATurrbkEPSEVRNvOk8QzK4O0APg5zsGBQFgVtKc/+c4BZpP/yrVZW+N1sxDGnTlK
         cYzC2LW2uwGlTVyAu3kntzcLWlR0qBSmaS1EmucnB/NCSxz3jxeTtRULf8gq3hSsbgWR
         70uOs89kOLSTJAxFvcyaoxTbyzVnjQbZiyEGmJ7UASkcrEjh9QqWVuBbXGKKzVA6vI+n
         F7Bi/lugrnHV6twsTfTQClQ36sJ4gxgIo/L5YskvRkusxB6REYkkNfOxyMuDECqbJdK1
         RRFWb+iFJLKpR8chTNwFZA15m9mx4mGTd40b5R+o3EldYrMpfu2owhv6bybuFvJCNEuF
         PAsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519019; x=1798123819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
        b=PZySiCehCju64dPaHbEwYQwypshrxs58aYIgc0YuGAAccJ0dHGlNHSZYZHYVzpVrdx
         IQFr1zo7Kuw+V8iBKR5ka/YYAjZ/EYZJGAzJYzrq0j1qUSuw6h+GjimYpCrp4q8rtj62
         Z4UM9AUj4fRaoqQsKVQH3ttLvgFxmEjZp0P44J8BA4GMCTOIoVyur1CzJ7ncDUkCpbJ8
         nzMllTrneGT1fYXKLxIdaYuRc6ss8kv+7WWO/cXY+lbj8kc99c966PvgYDUWOWcDvGWh
         U2mwhhMjdR2dOvu65ZGLgYToV2P+lz/LHQJQBOTsnagAcD5ZCHds7dcQdydQbSlHfRs0
         KZxw==
X-Gm-Message-State: AB4q+uH9bnTwV2nSeP/hGBUT2tFeB8pax2ei938OluQGeXGhayO3+ZGi
	CDWgesYbzXQxd2MarxvR/jKIs4FpEbd5r8RDA/UCoa5CiNBujmGVFQsS
X-Gm-Gg: AZFdTZdSU8gMmcexrXeJyGHhSGUKmrT+4Tr2dLVqijOexBdhMeFXG9E2cGSsBBOvOmO
	9RzNmO6w0Vb/JqCOeE7Gt1gsO0VcY/R8CQQTiLASEZiasIXeKr05oBx4YhNi+dOTBOl3m5qoLmp
	5Osy0wa8WKlh3vRs2sZ+u1cc0ErOJb+CY8LTGdh/FPMTmrOw4dCRoqm7pmXMjCtz0he0oo40FQB
	NGE9lhB/UhfH/wMYqkbjGoAXHE/GL1ImWBX7gkUb0Nf1UJ85gFG6n08yW66rBvZFNEBJ/1N12hK
	uD34GNvCZ1Ont+tmOjBjA6goZ/ADdoEEFWQ9n/J0M4EjTAfkJpyuz+Ogq7GGKCd+9WZruU1tpFj
	evqAsbAwFImRkTX6cWNlvox20PReJIhD2v6IhWVOJHDku/HaX7y0bQn7057TRDmjZL2jg0hJxag
	2uhWTuYbPfWBCNG/pQ/P8gbfOKms50QYaJ1bgWornN7sOEYKYjHJ2yw/8IKTEQCMN70/hQ/TkdA
	9WSonZwyo1LGXMMnuAe+KyA67AC9tDrmKkAIc4W/lMnGIT0VjHcIk3/5Ds0+uffLRVYvuA5Ed0a
	TK+tlNhNl13xoHNVELV/xaWZqIJ+yEuxl/O58NArtcCnJwJLFjeZ8P/VOk8=
X-Received: by 2002:a05:693c:63d2:b0:386:bd8:7abb with SMTP id 5a478bee46e88-38a6590981amr3226303eec.11.1797519019081;
        Thu, 17 Dec 2026 06:50:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm19350746eec.4.2026.12.17.06.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:50:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] usb: gadget: max3420_udc: do not hold spinlock across kthread_stop()
Date: Thu, 17 Dec 2026 22:50:11 +0800
Message-Id: <20261217145011.3934863-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

max3420_remove() holds spin_lock_irqsave(&udc->lock, flags) across
kthread_stop(udc->thread_task). kthread_stop() sleeps waiting for the
thread to exit, and max3420_thread() itself acquires udc->lock, causing
a sleeping-in-atomic bug and a potential deadlock on driver removal:

  BUG: sleeping function called from invalid context at
  kernel/sched/completion.c:116
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0
  preempt_count: 1, expected: 0
  Call Trace:
   __might_resched+0x13f/0x250
   __wait_for_common+0x3f/0x200
   kthread_stop+0x80/0x220
   max3420_remove+0x32/0x50 [max3420_udc]

Remove the spinlock around kthread_stop().

Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/usb/gadget/udc/max3420_udc.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/max3420_udc.c b/drivers/usb/gadget/udc/max3420_udc.c
index 6dbea43022a7e3..4779d9c74d5510 100644
--- a/drivers/usb/gadget/udc/max3420_udc.c
+++ b/drivers/usb/gadget/udc/max3420_udc.c
@@ -1296,15 +1296,10 @@ static int max3420_probe(struct spi_device *spi)
 static void max3420_remove(struct spi_device *spi)
 {
 	struct max3420_udc *udc = spi_get_drvdata(spi);
-	unsigned long flags;
 
 	usb_del_gadget_udc(&udc->gadget);
 
-	spin_lock_irqsave(&udc->lock, flags);
-
 	kthread_stop(udc->thread_task);
-
-	spin_unlock_irqrestore(&udc->lock, flags);
 }
 
 static const struct of_device_id max3420_udc_of_match[] = {
-- 
2.34.1


