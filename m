Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183194;
	b=t+pdPsEN8nyAUGSkA35l//zey46vQ1TIbQeUl9kDWaqJVc7SeQOKji6QnE4273psIZBH
	 USLxV8+O5UOPc7v5ECN3e8glWBSBa1TQmol+O8sCqyrLzhhppavCpn0bkV80T7CTkwJk0
	 EAOKc9B9OvF0g9zSpphums7Lb2RD8Lfd3RUvqxTFdkNvtlW7354tpH9Hqp//9BGoFLUyi
	 2Btk7vD0YIFlGq+Q6QSdqqvQz4SEUPtydqXxCf98/aGz1wA4xJTNgCncudBDiAJL+I03d
	 Q35YQnUh6AJ5DXTiUQGm7fqA/IiyGDPwPePNQ6yu4kcWE8pxpfmZx3/dqwGoHCqs8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=giQkJAoILGWVg4mFAg61tJEZK21SVb53Qeq4LapG6Wc=;
	b=sXpPsy5h2r5Lmu0gdPByMDTw+apZ6usIZL9lC1gCTmBUzh9+ggM0umViMaG7HtYMz2yo
	 cRm5OWcNcWh1ffrZYxe5wWjP0xI1FyPtvnpT4+Z8QHYECM61s49umFJMpH7BPJcg1zkvE
	 +AFtsRJN0LrNIouDEzBs8bimfympfirSKH22lBUKaTqtc8TmoeWQdMR2YiTDbHCE4nwpw
	 1GrNNF3uvq30coteM1qIF2YC1F/qiXM+trW1N95s3PpcyOLmetyUd+FF/QfY5b+TZiXnS
	 xiciLNMNfLWR0EPout4qoI9nuSuCCigVpUkblnuCtNdNnfgVLgZKKxoaye27KTNkhjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6RQf0NW;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17D7606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 07:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6RQf0NW
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso19821a91.3
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 23:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183193; x=1798787993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=giQkJAoILGWVg4mFAg61tJEZK21SVb53Qeq4LapG6Wc=;
        b=W6RQf0NWFHSFplYkxQxqL6MkEB2abifpda3t8zv/7iE3IfnLbKHke6Ka0tp8gdRiiS
         QjUZepXKFoPGrSsPp/0AHFGv2Tr/wgsWM8coCSVzNTeWJsWOdH+DxBVxEMI66E8OcJdC
         czZlb+Oh/Z2vbNzkxVmRCd7ESigwr0GS/S1HYd70tYU8f2cdbqCpobxqI+3hyOY4dESL
         kw0m70AURmXVCaDxmES3YFDgpNhz15jRUAxEPPUfx8ygCmP10XlnoqeAwbd6ysKVDLm8
         Gjv8nm5/v0+f4R9BG/qPit0M489859e0pkiQFCL07QidQ/3J0SiaKKmSH1nuuuMTqTnL
         BT3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183193; x=1798787993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giQkJAoILGWVg4mFAg61tJEZK21SVb53Qeq4LapG6Wc=;
        b=JPPcQQTU1jqKbRLTV+CvElaem1Oeuic5jeZK7yXYBnYQMGTpsQrc0y9AZKqoo1f4l7
         HpjzdPSI/tD2SBYr0FOwf3wTk6C1eqT9xU+wjFR0Vvo3OK7C8MXJnZ9nAK9vhLWbtR+V
         mU16HMJ83LiRbD4Ka6twOVoDWkq4JOZ9a2qrG5c/qIoM/ZYQ2M7L339udNfWTuMRBlht
         BgPLRnWHaY7jYeE1BeB/KHTF26hE3xQGVa1PzVvASzKfqXmZAMMPpj+JnXsGlc6WSp6T
         sylQqz1b7NhSwiF4DRBwJOT/09lxSslyb25427D1pqurCY1E3G3opb25kd6nRHQRglje
         TBZg==
X-Gm-Message-State: AB4q+uEOvRnPFELc8BvTn7gqG+HxlCLf0uuv7UpoD5IdU4ZsoiKAj7QM
	vodBr1Ktl8FKAKi/GxQ+8XzAN/33lT9iJ3iuEzz5GPetRhUV/Rh1j8sq
X-Gm-Gg: AZFdTZcJKxjapHhiVcu/8d1LEzDGnDkyEL0ZmrY9FLc4j+UWB8iyzAvD/j8rBYPKToo
	qMSLwJXe/u5rP0YXf6Jz2fE9KLo3ySMYB9RGfIN+XAgTo1ejP3d45GmhPeVNit0TS/uIVibO6lf
	/3JMLBdfdwpe6v7gVh32wX3gUypeHiDUHMxU1SZYcy6C3PoyhCbCArccmLF+VmbNgpuZxUB5JSK
	3jUVqsnEWYa0iR46Z/auluftehGsVhBwo2Rt7tnNly8dnPxZ2wbD39UivJl3sGesq04M4mpvWFa
	BgrJEm6czLydLsJxtknTs7E4lg6L0vL5MWntyJuAvJ/HsUpImxT1rdvTTO5JTge+SK4JHTrOx6f
	NVxKKiSUDQtwwbttPFY+2exSzu+TsGxdAITRu9mv0cJuZ2ZZztDDLF+ANHfg2bxu4zQoH3BdF4R
	LFRbiJO36Ri4Ircy1pWwsqQ5LFL+4uC0aIGYYAZldWiRkLjTyrOn1f6BDgTKfzDiWGdbVp3DBiC
	DrkQClv/unqL3L1nFD1YMRjv1K5/EKjoc2Y21JVQjZlV09JG/rn66x+qPQhx29ima50FslV/M45
	UU57rwJ6jEt59+V/q1wlvjNZNBSBbRK0GiHl+CGfmjEB0RF/umCYC/WHso5005ar/w1gOT5XXjU
	RvwCb+24=
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr1955707a91.30.1798183193132;
        Thu, 24 Dec 2026 23:19:53 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm32481794a91.3.2026.12.24.23.19.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:19:52 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: vz@mleia.com,
	piotr.wojtaszczyk@timesys.com
Cc: linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] usb: gadget: lpc32xx_udc: Disable interrupts in lpc32xx_stop()
Date: Fri, 25 Dec 2026 15:19:51 +0800
Message-ID: <20261225071951.34237-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

lpc32xx_stop() runs in process context and takes udc->lock with interrupts
enabled, while the LP, HP, and DMA hard-IRQ handlers take the same lock.
This creates an IRQ-unsafe lock context. On an SMP build, an interrupt
delivered to a CPU holding udc->lock in lpc32xx_stop() spins forever.

Take udc->lock with spin_lock_irqsave() in both critical sections and
release it with spin_unlock_irqrestore(), matching the other
process-context users of udc->lock in the driver.

This potential bug was found by an experimental static analyzer 
for concurrency bugs.

Fixes: 24a28e428351 ("USB: gadget driver for LPC32xx")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/usb/gadget/udc/lpc32xx_udc.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -2910,6 +2910,7 @@ static int lpc32xx_stop(struct usb_gadget *gadget)
 static int lpc32xx_stop(struct usb_gadget *gadget)
 {
 	struct lpc32xx_udc *udc = to_udc(gadget);
+	unsigned long flags;
 
 	i2c_smbus_write_byte_data(udc->isp1301_i2c_client,
 		ISP1301_I2C_INTERRUPT_FALLING | ISP1301_I2C_REG_CLEAR_ADDR, ~0);
@@ -2919,6 +2920,6 @@ static int lpc32xx_stop(struct usb_gadget *gadget)
 	if (udc->clocked) {
-		spin_lock(&udc->lock);
+		spin_lock_irqsave(&udc->lock, flags);
 		stop_activity(udc);
-		spin_unlock(&udc->lock);
+		spin_unlock_irqrestore(&udc->lock, flags);
 
 		/*
@@ -2929,9 +2930,9 @@ static int lpc32xx_stop(struct usb_gadget *gadget)
 		if (atomic_read(&udc->enabled_ep_cnt))
 			wait_event_interruptible(udc->ep_disable_wait_queue,
 				(atomic_read(&udc->enabled_ep_cnt) == 0));
 
-		spin_lock(&udc->lock);
+		spin_lock_irqsave(&udc->lock, flags);
 		udc_clk_set(udc, 0);
-		spin_unlock(&udc->lock);
+		spin_unlock_irqrestore(&udc->lock, flags);
 	}
 
-- 
2.46.0

