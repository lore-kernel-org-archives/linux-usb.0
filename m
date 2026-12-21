Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888998;
	b=f6ZFRFkBalVLsBIODC5UmX63AfhYquVb3XNcF7/Sj/SfKEMTFdCsz0qQkWN1fzWd5ngt
	 USm8kOIY71GqRnEbi+wRW9X2jpshOpMX0iorocUcNcTH85FEMy38Qgxu6c357e4S5Ko/r
	 8FIq0sfBaexww32Zh0I8N8e7U5SsVzWPnqkCH2u69pRiXMrX1TJD4Od/USG/ueaXAYRha
	 0DmB8DQtMDQo4+ejDg0ZJmO47x4wa8vKCkD2PRmChGb6489RE0tW5cEZEMGqZGp4OMWFw
	 vxvNDtnC+pgNKEJZ/Ng1ZaRdS//3rTk5NeZ5cmTpEJjNyXfqg9uv6mVonMSrrr3Na0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888998;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pEC1Vr2sqy4BXdusBYW0q47RtYK+65nxzM4Hifro560=;
	b=SD80+tsnFv8ogxht6Go9JmeKS6F85qim2yjyWHjS2u4EjGgUceP5XFbflJOUj4g0Gthk
	 sjmZ799GB34JrqSAZMDywEKaHmdyoKDyzPE6jHxLsMYxxYp8/MRIvyNf0gFsQTb61hW5e
	 3JghJUjAkr6JrgQvhCHGN66FkknvE/d7nqIKSTL8tNlEFhy3hGTMTMYI0oP7LJt5mE9rh
	 7qbT76fLeS2OuQaVbUty1tRHN40L+WwyxP3Aa3NY/Mnjla7HMv06K0t/8/ag6H04vEbWQ
	 yG56wlQQBV9KLuxMMuj+DRlHn6EkzzEpJo5gRmEIi+1Sjm5szCgVDRjrRZpkc6hj6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Kw1Au/ti";
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BCD0606A333;
	Mon, 21 Dec 2026 21:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCD0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Kw1Au/ti
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=pEC1Vr2sqy4BXdusBYW0q47RtYK+65nxzM4Hifro560=;
	b=Kw1Au/tiYyN0awywYWB0XdZjZg1kLUzUx3xKg6t7spyh1Kjp+EkE8CydCo4J0B
	HxDa5s5SZPZZhLGiT2JM7QFjx3uno1+9M2sxFBFhUN8z4xfeJ4fkecopcOWatfm6
	mNAe/Zj2/FK0PofOjOGKCJw3JZ5qZUSj8VNJvE/n/0x3A=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA35h3hmylriVS_AA--.36796S2;
	Tue, 22 Dec 2026 05:36:33 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wA3IVvfmylrGhQzAQ--.47555S2;
	Tue, 22 Dec 2026 05:36:33 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Oliver Neukum <oneukum@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] USB: cdc-acm: release write_lock before unlinking URBs in
 flush_buffer
Date: Tue, 22 Dec 2026 05:36:31 +0800
Message-ID: <179788899167.243262.4803851753874749477@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgA35h3hmylriVS_AA--.36796S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7uFy8ury3WF4Uuw4xXF1UKFg_yoW8uF1DpF
	WIg34Ykr4qqrZ2gFnrGr1qyFWS9as7KasrCry3Wa45ZF1UXw15Wa4Iya4Svr1jqws7X3ZI
	qry8t34rWF4UC3DanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij
	64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_
	Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa
	7IUejZX7UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGspRmUGnQAAs9

acm_tty_flush_buffer() calls usb_unlink_urb(acm->wb[i].urb) while
holding acm->write_lock.  When a host controller driver completes an
unlinked URB synchronously, usb_unlink_urb() invokes the completion
callback acm_write_bulk(), which calls
spin_lock_irqsave(&acm->write_lock, flags) and self-deadlocks.

Collect the active write URBs with usb_get_urb() while holding
acm->write_lock, release the spinlock, and then unlink and put each URB.
Taking a reference on each URB keeps it valid across the unlocked
usb_unlink_urb() call.

Fixes: 09867af36969 ("USB: cdc-acm: support flushing write buffers (TCOFLUSH)")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/usb/class/cdc-acm.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 4a0c7806fc0b..39cd152e11cc 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -900,14 +900,20 @@ static unsigned int acm_tty_write_room(struct tty_struct *tty)
 static void acm_tty_flush_buffer(struct tty_struct *tty)
 {
 	struct acm *acm = tty->driver_data;
+	struct urb *urbs[ACM_NW];
 	unsigned long flags;
-	int i;
+	int i, n = 0;
 
 	spin_lock_irqsave(&acm->write_lock, flags);
 	for (i = 0; i < ACM_NW; i++)
 		if (acm->wb[i].use)
-			usb_unlink_urb(acm->wb[i].urb);
+			urbs[n++] = usb_get_urb(acm->wb[i].urb);
 	spin_unlock_irqrestore(&acm->write_lock, flags);
+
+	for (i = 0; i < n; i++) {
+		usb_unlink_urb(urbs[i]);
+		usb_put_urb(urbs[i]);
+	}
 }
 
 static unsigned int acm_tty_chars_in_buffer(struct tty_struct *tty)

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

