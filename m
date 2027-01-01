Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818172;
	b=IYyczpSH2DUZSZL2lANM6fde+64Y/VkBAHYLi4VyKhx1xU3vO+cYX8kAB6vQqLQsZfK5
	 16NaLvZfNhOBh54sZ6IgomkKZF9665dn4nHDYmqBWhcAWq1NJlY61aVO1eZ7StukwRLzv
	 6Gat8VP9nIq37/DF2UVqOZx7pDbPJwQkTeGkG73vwFYlCmvhsbiNUwXxRwIReSnDTiStZ
	 li+onyVBzU+pXiHowdTNCg2TKXnBKVWcFZtHx/AX0ttGk+wIP64QoTg/MSyyOR6bVNCvh
	 4pLor1YvyHrLxTF0X/KV+hOTS+1+EYsZ7XpFHvPe9DegygkNqOps8yB6NocwxLARdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818172;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ilEv8DEpdct0uNpy58aZFWPde7e7O9gwPm9MGv6V3k0=;
	b=3vpTfnfG5Heqo78gWniVE+pnPx3sMifv3qMnBCdo8LNAznKdR/LfadrZFIkJpI7lPjpG
	 lTKPSUjlNzdH/H+t7cbpBtS8JVp5wDoheNQr2Zmlp6zDZYB1+6WaIclU4MWDsv/le7u0I
	 A1LJr6Hm9RPGHbDWVPUnHrg2EGMEHIbWyoyfDVeBejBaGP2HrfE4QFFRMaxmPjic0pJJu
	 opT334TPa1gEqXhPKFjrYGmAys/5SK9XwZd69Jhq8512WYKiim1CR4H3Z55Umvz0pUvHT
	 Q8ZtfUvNz9G9D5ZnIY72jPwaG/WcSYSX+UTpGXwMtiai/NGxlU/JQc0spLe7q6uN1Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA81C606A689;
	Fri,  1 Jan 2027 15:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA81C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S13;
	Fri, 01 Jan 2027 23:42:50 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,linux-kernel@vger.kernel.org
Subject: [PATCH] USB: core: add smp_mb__after_atomic() in usb_hcd_submit_urb()
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S13
X-Coremail-Antispam: 1UD129KBjvJXoW7Kry3Gry5uw17Aw1rCw18AFb_yoW8ur4fpr
	Z5Kryrtr1vgFW2vws7Jan7Zr1Fvw4Fka45Gr4fWFy8uasrG3y5Aa4xGa1SyF1DJr1kJryx
	Xa1xu3yfWFs8AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
	vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
	6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
	AK67AK6ryrMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bo
	IDcUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

usb_hcd_submit_urb() increments urb->use_count with a relaxed
atomic_inc() and omits smp_mb__after_atomic() before
usb_hcd_link_urb_to_ep() checks atomic_read(&urb->reject) under
spin_lock(&hcd_urb_list_lock). On ARM64 and RISC-V with queued
spinlocks, spin_lock() is acquire-only, so the increment of
urb->use_count can reorder past the load of urb->reject. Root-hub
submissions and zero-length/PIO transfers also skip map_urb_for_dma().

usb_poison_urb() and usb_kill_urb() both execute
atomic_inc(&urb->reject); smp_mb__after_atomic();, unlink under the
separate hcd_urb_unlink_lock, and check atomic_read(&urb->use_count) ==
0 on wait_event()'s fast path. Without the matching barrier after
atomic_inc(&urb->use_count), either call can observe use_count == 0 and
return while the URB is still linked and active, breaking its
idle-on-return contract and risking UAF.

Add smp_mb__after_atomic() immediately after atomic_inc(&urb->use_count)
in usb_hcd_submit_urb(), matching the existing barriers on the submit
error path, __usb_hcd_giveback_urb(), usb_kill_urb(), and
usb_poison_urb().

Fixes: 9a9bf406df3c ("USB: separate out endpoint queue management and DMA mapping routines")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked under an
AArch64 ordering model (before: submit sees reject==0 while poison/kill
sees use_count==0; after: prevented). Not run on ARM64 or RISC-V USB
hardware.
diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
index 7869403..445ba3f 100644
--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -1523,6 +1523,8 @@ int usb_hcd_submit_urb (struct urb *urb, gfp_t mem_flags)
 	 */
 	usb_get_urb(urb);
 	atomic_inc(&urb->use_count);
+	/* Order use_count increment before reject check; pairs with usb_{kill,poison}_urb(). */
+	smp_mb__after_atomic();
 	atomic_inc(&urb->dev->urbnum);
 	usbmon_urb_submit(&hcd->self, urb);
 

