Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866928;
	b=G+mqFhOZnXjIokkUuAtTs2ntwiO68yDt4OPsasMtJyca8uGd/7Z5BJfDAfA6cRs7w7fV
	 gQkATJU+z5TpTPv6dg2LDg2is0BmbKbwMdOxtoBQc559HuLyBiJXLqqR12TBGo/24odE4
	 aPdHk6USDLkma2eq/sY6yoldgU86mKvqdf2NaDyaKobWBz2D4Qxe+LTRFYBHao14rAN7P
	 a5Cz1imkWK1Jeasumn+kGIFBLECfpMnjHo5nG79QNlaNQq6s323lkjgfe/fBwW0Lyg13x
	 YZVg00ZXv2gqHYEV8w9eAK0pBygqKC8z4hpBuby9q8Ix234JfEjomoH4i/8AeO1z+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866928;
	h=DMARC-Filter:Received:From:To:Cc:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=CKdGVE5kHH8ZTFOsglo4eFph+IxT6awMScqSY1ABYeI=;
	b=2OcKKfHyA8n5XdlR8xLGHLhgiht5KEnyMozNsu8KwjR0k1YFgPhDNl5TitBKZQgZJO/t
	 LoDs0UJ7wGhFWE0g0YQ2pJCEOidJWu/9+bEZ9YSo4rU/D3Khe9OFC3b2EG5C7n08gdt84
	 gI7QMRTJ1Y+VkcwYDKdnNyxeCYmN8HNW8QLSB4vpHH/UeI44iB/zlnH7Z1WnPCsAvgt41
	 LsDP/yPnbX+3AG11VZsOSOVX3anyfnohyIpgk87Ehgr8OYqKChhJKJEXMQBhI6BSp8Qtz
	 7lBbUHBWjzBPrUMDnEZBf5P5KO8Cl6RMb5N8KE5UBg/WyJ01PTopLv1JQPPs/e5vOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C43606A685;
	Sat,  2 Jan 2027 05:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C43606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn8VzlhzhreE5nAQ--.11976S3;
	Sat, 02 Jan 2027 13:15:17 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To:
 Greg KH <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 13:15:17 +0800
Message-ID: <179886691773.2755348.4640259036010710359@otcaix.iscas.ac.cn>
In-Reply-To: <aca14c4b-de69-4c21-8452-a45bb6728041@rowland.harvard.edu>
References: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
 <aca14c4b-de69-4c21-8452-a45bb6728041@rowland.harvard.edu>
Subject:
 [PATCH v2] USB: core: add smp_mb__after_atomic() in usb_hcd_submit_urb()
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
X-CM-TRANSID:rQCowABn8VzlhzhreE5nAQ--.11976S3
X-Coremail-Antispam: 1UD129KBjvJXoW7KFWfXr15JrykuFyxCr17Jrb_yoW8uFW8pr
	Z5Wr18XF1qgF47Zr4kJan7ZryFvw1Fka48Cr4rWa48uasrK3y5Aa4xGa1fGF1DJr1kAryj
	va17u3yfGFn8JFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPjb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE14
	v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUg-B_UUUU
	U
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

usb_hcd_submit_urb() increments urb->use_count with atomic_inc() and
later checks atomic_read(&urb->reject) in usb_hcd_link_urb_to_ep().
There are no full memory barriers between the atomic_inc() and the
atomic_read(), so on ARM64 and RISC-V the increment can be reordered
past the load.

usb_poison_urb() and usb_kill_urb() both execute
atomic_inc(&urb->reject); smp_mb__after_atomic(); and then check
atomic_read(&urb->use_count) == 0 on wait_event()'s fast path. Without
the matching barrier after atomic_inc(&urb->use_count), either routine
can observe use_count == 0 and return while the URB is still linked and
active, breaking its idle-on-return contract and risking UAF.

Add smp_mb__after_atomic() immediately after atomic_inc(&urb->use_count)
in usb_hcd_submit_urb(), matching the existing barriers on the submit
error path, __usb_hcd_giveback_urb(), usb_kill_urb(), and
usb_poison_urb().

Fixes: 9a9bf406df3c ("USB: separate out endpoint queue management and DMA mapping routines")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Trim unrelated locking and DMA mapping details from the changelog and
  clarify "either routine" per Alan Stern's review.
- Match the comment style of the other smp_mb__after_atomic() sites in
  drivers/usb/core/hcd.c and name usb_hcd_link_urb_to_ep() explicitly.

Verified against torvalds/linux 4282ca8931bb (git apply --check).
Not run on ARM64 or RISC-V USB hardware.

diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
index e49af7f..3993e5a 100644
--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -1524,6 +1524,12 @@ int usb_hcd_submit_urb (struct urb *urb, gfp_t mem_flags)
 	 */
 	usb_get_urb(urb);
 	atomic_inc(&urb->use_count);
+	/*
+	 * Order the increment of urb->use_count above before the check of
+	 * urb->reject in usb_hcd_link_urb_to_ep().  Pairs with the memory
+	 * barriers in usb_kill_urb() and usb_poison_urb().
+	 */
+	smp_mb__after_atomic();
 	atomic_inc(&urb->dev->urbnum);
 	usbmon_urb_submit(&hcd->self, urb);
 

