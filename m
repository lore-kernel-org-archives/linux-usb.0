Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566328;
	b=sledY4VA8wG2z2RqOoaRDmjnshllkkqORRkgwrqbI3xesvjiPyCMcNkK+Y91Cs7AN4QU
	 jzGsuCEdriTkJ8QEE+/soFnyf3Wjk44Z47NU7LC5mYKcxDZTpCsi9EoclBlxcr6xnTRZF
	 lH+sFcwePs7ELTEqi6/99QMZikXCf9t8Ck3+xu6ACEmGB4vU3Y7OIgbUQ3nT2tn89n8pC
	 qrydwI/uhGNZB0aDAjGsmotjdbpUMjv8hiTwBjGUak0Mw28qrPdyg+fevPPa1ONEEtrZd
	 V+E5Oy69zV93FtFT9WGfnNlEHYx/DfiYv7jxZNJ4Toh9yFYJ1xb0EfgAAvVg44jlkiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
	b=oZ7l3qnGuTbHvPKXxlihm2VlobxGl4QSUEwE28WNAhhRc8AwwlGZdmCYChf3PjXRXCZe
	 YOmvvXqUut1P4e7RcHQnNq6/IHM+fIJon6wCarbaCMSP9wE0LCgu0tyFoB5p+ztP0pmct
	 qNR3wHk2Vy/+36HPJeHeLVnCFzBnoRFxDcg8VtRUkfH9xyG2+MTmYPezjZu1BvLVsazKg
	 9ORnZKBT5X2vrAVjSJcqDf6Ts/JbZzyW9ZGuN17Aht6IE0tES/X+HC1SID51wTdKTlmrz
	 E7ivhx5d26ta1kNdsMSApADIIt3siiCPtdLa/7eF4Neak63uKCf2Gs4tMqrftlRZ9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLDr9VDq;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685A2606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 03:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLDr9VDq
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so3787453eec.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566326; x=1798171126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
        b=uLDr9VDqg4PhYXCiPfCe18EJQxj6ipv0edJcE7B2iH7xeovoAtSvQztAGah5rhl4IM
         rVFpbz8ux7wJi42cn0wkKdxJOQXg+lgiSw9vDs21s+qUHc77oX92OwV5FNt4Y/GsDwiy
         NFa3Rs9eRPDRNtN2EgE1vYqzJGjOXol/cF1xnEKmQD9lLwhyPf1gmeypU7/eOQlH0iPV
         x2RWVAYJfEsLnZxqT5RAwil0jL2AtWtSQg2QdzY77Cg3Yz667NfrBN0X+FAceBygqMxF
         Um2c9rVUB+paEJUpeR0eQoQq6FOfFwIEdWuhPVrERsUZdLtU1iibWh164F3bDj3B8jGV
         76Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566326; x=1798171126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
        b=Y2KWroguMHFX1+zA1yHMYUU9ydUCQfL3sGf8LpjBDUSIVMnntB8Twjb0ndzNcxpcn6
         i8aEMmbmaa0AHJGkopgJP2zkGLiX/zPQl+nbddxcw/Admq9ux8qaWDEEzL8FmCZ7uRov
         XjA2fW9apNOxOMkbVNTYXQJwvy0V5sp2K5bOcxy1wyd6TfZ8UxRexf1TAPNnvLCXOT53
         fikCDHedHz8rWQ7NSyAJ8EgtGc6K7ImItdsKDot24149ZjFHhBinZnt5HuR2PS1hYI7T
         huX6Xd0SKTHiodlHUPQxJeeBgZqVmHU0VIvawf+AtUvAYqEcdPmJPhIYNHORgqvfZAxy
         se8A==
X-Forwarded-Encrypted: i=1; AL+hErHX4xEQtRm/a+/K6/pHMmqHA0e40BOlDJDITCCZqy6CWlMnZ3wj7CNn+jdDmycJwpv/tZzv6P4A4NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYv7BcZ9X3Mi9suHbzb9GTpUGFYHRQaAILeEFxfwNnYJBjf3GH
	KOhFS2ZUDAFaGXuVPu48S1n02QQstrfveSxt7QvP4xRSkKTooMc5pSh60cqNx2+9JaM=
X-Gm-Gg: AZFdTZcjFGbF43a26cHZqgDVJhIy3Sx9V3ga0lUMPfaT6FugXcamV+K2GlikpP7ChQO
	xl41C+b4dBjmNlAx6Ho1/ATxdjA56SlsmqVtJHMiO1EuSooBZqNVCaX2PK/9cjJuG2NWvR/scuy
	k61kgkcxNPhv7Cq51OPOxuzbKrEaBECOHdmAGAyHqsB86VKl+ye0sC96+5zISy/fyuKhaRPMLOk
	1kzqxhS1MSCkqS23APDKqCx4LUoC7mAs3w8IPq+QnBxF+nGGYfBbYI2PH4WKvv6yCHpr+/Sb9lU
	WoAb3C9OCZ/U4cwnQvWGGejNCwpr3goOZq7GwKC9af6+SoRZWSPYDFXp6VPbfzizQjv5HARxKLP
	Tl7E+C4jN3bvWLEmCTTssKcvnFBtM3Ljv7b2gHaNLTiWisCucEuxFyUILrAOpuvw/lzZzyXntD8
	+wbBIqy5YYQCGzSWJ05M50PvtkqynjK/qHPpfVODSYKTLW3qpUnV9oI+Az6MJirWyfTu57OIlf/
	6cSEiG06FMO4/KELg1yUNT3P4ptel7zvtR2xUZp3bV8IC/Md0Ziyp+s85vtFbXZIiLkCzJGxLQO
	zvhCqLDSEsFGdoUKCyq522RtBVXMm4hUz4oXr701KU2xd9u9ZzTbumS6hn4=
X-Received: by 2002:a05:7301:2f85:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-38a725f2a67mr6321548eec.20.1797566326019;
        Thu, 17 Dec 2026 19:58:46 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm15128381eec.16.2026.12.17.19.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:58:45 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Peter Chen <peter.chen@kernel.org>,
	Pawel Laszczak <pawell@cadence.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@ti.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] usb: cdns3: call cdns_resume() outside cdns->lock
Date: Fri, 18 Dec 2026 11:58:37 +0800
Message-Id: <20261218035837.1345-1-xyangxi5@gmail.com>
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

cdns3_controller_resume() calls cdns_resume(cdns) while holding
spin_lock_irqsave(&cdns->lock, flags). When power was lost during
suspend and !cdns->role_sw, cdns_resume() can call cdns_hw_role_switch(),
which calls sleeping functions including pm_runtime_get_sync(),
cdns_role_stop()/cdns_role_start() (acquiring cdns->mutex), and
pm_runtime_put_sync(), triggering:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 102, name: busybox
  preempt_count: 1, expected: 0
  ...
   #6: (&cdns->lock){....}-{3:3}, at: cdns3_controller_resume.isra.0+0xc4/0x130
  Call Trace:
   <TASK>
   __might_resched+0x13f/0x250
   __mutex_lock+0x62/0x1090
   cdns_role_stop+0x3e/0x80
   cdns_hw_role_switch.part.0+0x32/0xa0
   cdns3_controller_resume.isra.0+0xcf/0x130
   dpm_run_callback+0x92/0x270

Move cdns_resume(cdns) before spin_lock_irqsave(&cdns->lock, flags) so
only the cdns->in_lpm update runs under cdns->lock, matching
cdns3_controller_suspend(). None of the role resume callbacks
(cdns3_gadget_resume(), cdnsp_gadget_resume(), cdns_host_resume())
expect cdns->lock to be held.

Fixes: 2cf2581cd229 ("usb: cdns3: add power lost support for system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/usb/cdns3/cdns3-plat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-plat.c b/drivers/usb/cdns3/cdns3-plat.c
index af67e8bc160c83..c33ec853a5a03b 100644
--- a/drivers/usb/cdns3/cdns3-plat.c
+++ b/drivers/usb/cdns3/cdns3-plat.c
@@ -292,8 +292,8 @@ static int cdns3_controller_resume(struct device *dev, pm_message_t msg)
 
 	cdns3_set_platform_suspend(cdns->dev, false, false);
 
-	spin_lock_irqsave(&cdns->lock, flags);
 	cdns_resume(cdns);
+	spin_lock_irqsave(&cdns->lock, flags);
 	cdns->in_lpm = false;
 	spin_unlock_irqrestore(&cdns->lock, flags);
 	cdns_set_active(cdns, !PMSG_IS_AUTO(msg));
-- 
2.34.1

