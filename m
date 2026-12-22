Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899670;
	b=DFLh6F9v/VezId5eOiwWbtAgiQC+MQHcUjs5jcVx5v0O6JkbdcEuBXY7fG1EIW2JalXy
	 ArpC/nOna8kVwKmxzS7fMkRMgO6LYpXoSJOyFPdfs//jf/O38/dSssT9QdjFnB1cVKAYD
	 d7HXPpRn+ifK7yyiLbC1OCzQQ5hU1S8HQggAnhZL/XqTQwhz3C8YK+uflpHET14vyy15Z
	 zdcKU1/VaNM+Uw6d5xxqkHrptHBLIfZHAHKLKcIJ3fcWPrY1kUbStzT85N71vftA1TgNO
	 zIj5FUE38yNOjArmK+7lviao6A58hBIX0DePerWjeoVdu+uFJH6Eh8aTUKa9qFw+DvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899670;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yE1NTqb5Bf/2+SKMlMPyfMDhDfaugLxBfR8R5K5sbQA=;
	b=hH/3zt5fCqskUeWI9xS1g+zkxGJL9yI6EeLMhvcwfoulQS4BXuGyI8T4FSU1FS7pnOJn
	 49/bfojSqujUcrUvHZiBIYZq1dSPRt+/Uka3982HNb5AX1h91CLWqNO7IpBGICFRiIghm
	 1tlqz+ngoVVJMZ25DILEAogVORtRgiPxY7IrA8kJyhllqiEyGx+G4vtfXT0EzSYbENggN
	 uX4Vbv0AfeHmFboPKzgPl022xf70+KH6gCjbNhMgbNnvajkkgKbYqBS7owEODh+ZFcW8V
	 MhCZdvttHSaDGB2/Wh5xDDQFn3lyJFN7fHT9SAfBEkPBqqTk/dKcNLrWLaXlcNtx6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Qxyt8YFz;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 652CD606A31A;
	Tue, 22 Dec 2026 00:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 652CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Qxyt8YFz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=yE1NTqb5Bf/2+SKMlMPyfMDhDfaugLxBfR8R5K5sbQA=;
	b=Qxyt8YFz5zKVErE1YRC57gLyDXZL+TTSCa1VrE0zGAIcbYgd1hcYIrpyxKhqRe
	tpfT1Z223r1ULHq8UZGEcTcgaykSC5P8GwgPbO41Me5r5SFTwK3EJyaR7pvfvwBW
	GpDfs66iXQxiaLN4kLXmfQ2TcFV9LlntuaQ1yloe07aDI=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAH_ReQxSlrIfeLAA--.31864S2;
	Tue, 22 Dec 2026 08:34:24 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wBH9FmPxSlr7JUzAQ--.47871S2;
	Tue, 22 Dec 2026 08:34:24 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] usb: misc: uss720: release asynclock before unlinking URBs
Date: Tue, 22 Dec 2026 08:34:23 +0800
Message-ID: <179789966362.243262.3902460585785971597@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAH_ReQxSlrIfeLAA--.31864S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCF18WFWDXw45CFWUKryrCrg_yoW5Gw43pr
	47J34FkrWUZa10gF48Ars0kFZ5Aws2krn8GFyjq343ZryaqayDtFySqryjvr98Ars7C3s5
	Kr1DAFZ3KF4j9aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8x
	CEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0U
	Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2
	IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI
	42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E
	87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnXeOtUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzULVAAAsq

kill_all_async_requests_priv() iterates priv->asynclist and calls
usb_unlink_urb(rq->urb) while holding priv->asynclock.  When a host
controller driver invokes async_complete() synchronously during
usb_unlink_urb() and drops the last reference on rq via kref_put(),
destroy_async() tries to acquire priv->asynclock to unlink rq->asynclist
and self-deadlocks.

Under priv->asynclock, take a reference on each live request with
kref_get_unless_zero() and move it to a temporary list, then drop
priv->asynclock before calling usb_unlink_urb(), detaching the request
from the temporary list, and dropping the temporary kref reference.
Holding the kref reference across usb_unlink_urb() prevents
destroy_async() from freeing rq or touching rq->asynclist prematurely.

Fixes: 0f36163d3abe ("[PATCH] usb: fix uss720 schedule with interrupts off")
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

 drivers/usb/misc/uss720.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/misc/uss720.c b/drivers/usb/misc/uss720.c
index bd0ad7c3261d..bea756d5ec04 100644
--- a/drivers/usb/misc/uss720.c
+++ b/drivers/usb/misc/uss720.c
@@ -175,16 +175,25 @@ static struct uss720_async_request *submit_async_request(struct parport_uss720_p
 
 static unsigned int kill_all_async_requests_priv(struct parport_uss720_private *priv)
 {
-	struct uss720_async_request *rq;
+	struct uss720_async_request *rq, *next;
+	LIST_HEAD(killed);
 	unsigned long flags;
 	unsigned int ret = 0;
 
 	spin_lock_irqsave(&priv->asynclock, flags);
-	list_for_each_entry(rq, &priv->asynclist, asynclist) {
+	list_for_each_entry_safe(rq, next, &priv->asynclist, asynclist) {
+		if (kref_get_unless_zero(&rq->ref_count))
+			list_move_tail(&rq->asynclist, &killed);
+	}
+	spin_unlock_irqrestore(&priv->asynclock, flags);
+
+	list_for_each_entry_safe(rq, next, &killed, asynclist) {
 		usb_unlink_urb(rq->urb);
 		ret++;
+		list_del_init(&rq->asynclist);
+		kref_put(&rq->ref_count, destroy_async);
 	}
-	spin_unlock_irqrestore(&priv->asynclock, flags);
+
 	return ret;
 }
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

