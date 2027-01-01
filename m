Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818450;
	b=XVVNNbx5saamD6XkvyTHz/3OhzCT3MKpFO0Y8psWORSSwgnWp97pFTjAU97ZJv3I1c8M
	 +QtFJ7Sf7LmnS0yO00wo8svKRKASQNHBNe7EB5QULldFkP2ZshqLRRrvJsKY/h0HNEwIG
	 jhsWde7GQrMaSkRheqSyJo0ucx65/ZqBF3sfg1pOie05AjjkMj4FtUHpADuNLyjk2TkLB
	 o8lqChGpQDcKpvzwF0yvkk+9xS7SPFihJy0U4OswOdE7V/pY00HjM5J18DOea24+ignJP
	 tY8/U0gDvvDVcMwFLa3mBEO4vn0Xrmd/ZIVOa6X6F++kzuGU/n5kDBkIPadtZmhX9hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818450;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Eii/wbSOuLPJfmXkdcBvKEdSt/Xi6MwBmABaQ/8wUbM=;
	b=LggxOi/ZLbLDWN3wRGqF9K8xeZqx42NEBjr8WKIDYFLoGnx27baNGGzkWeK573k1U5pY
	 Su+8SQIioQuY1cRefRfkhCkuBMwXm6Zyicc49Un4XNIe/RsA0K8aBa4hKiHZb2X9tL0mJ
	 wctSgoWPYARGPLMuCVu8PGwh97Z7W6bV8WEp2Bw4Ft0+VIu+LP24RCr59s4Cb9CydSc0m
	 9oszHuWShzoyJv+kkJ3RgrsiY0MvgeiK8wd69PHYfZSBXeVOeuhrvYavxUZ/He4HHUfSD
	 c9DR9W3vqYQ7RBPp9wC+9M7vqFJV+swNbogtg8ld2twwA5hnzbVqC1Siv6LRM45k1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NFh4ac2m;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F650606A31F;
	Fri,  1 Jan 2027 15:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F650606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NFh4ac2m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=Eii/w
	bSOuLPJfmXkdcBvKEdSt/Xi6MwBmABaQ/8wUbM=; b=NFh4ac2mRpcpwuOq397Gv
	Has+Xy2CDMBgUtJRRWzvRFSArSib/we4BiQGqwpDGI4a7qEM0ZZZ9+iwO+kBMNpV
	lLGBtzVX6HnG2b72SV8xFRKcpQnJJtIeLTiXTzO6FbB1kf1vF3hXn2dvBW0yO2bN
	zvC69J+5d20LiDyQ0B4waM=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQB3_7qMyjdr8GxkAA--.63210S2;
	Fri, 01 Jan 2027 23:47:24 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hongren Zheng <i@zenithal.me>,
	Niels Dossche <dossche.niels@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usbip: stub: fix device lock deadlock in tweak_set_configuration_cmd()
Date: Fri,  1 Jan 2027 23:47:20 +0800
Message-ID: <20270101154720.5889-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yAQGZQB3_7qMyjdr8GxkAA--.63210S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZF1ktF4kJFy5XFy3tF13urg_yoWrCFyxpa
	9rXFWYyryUXF1Y9r4kJFW8Gw18Zws2k3yfAry7K347CrsxA3yvyFy8tw1Sqr4xurZ7J3yU
	WrWvgan8u34Uu3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU92b7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
	BIdaVFxhVjvjDU0xZFpf9x07jcJ5rUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgITCWs21LB0lwABsB

tweak_set_configuration_cmd() runs in the stub_rx kthread and acquires
sdev->udev's device lock unconditionally via usb_lock_device(). When the
exported USB device is disconnected or unbound from usbip-host, the
driver core invokes usb_unbind_device() -> stub_disconnect() while
holding udev->dev.mutex (usb_lock_device(udev)), creating a three-thread
deadlock:

  stub_disconnect() [holds udev->dev.mutex]
    -> shutdown_busid()
      -> usbip_event_add(&sdev->ud, SDEV_EVENT_REMOVED)
      -> usbip_stop_eh(&sdev->ud) [waits on ud->eh_waitq]

  event_handler() [on usbip_event workqueue]
    -> stub_shutdown_connection()
      -> kthread_stop_put(ud->tcp_rx) [waits for stub_rx exit]

  stub_rx_loop() [ud->tcp_rx]
    -> stub_recv_cmd_submit()
      -> tweak_special_requests()
        -> tweak_set_configuration_cmd()
          -> usb_lock_device(sdev->udev) [blocks on udev->dev.mutex]

Replace usb_lock_device() with usb_lock_device_for_reset(sdev->udev,
NULL), matching tweak_reset_device_cmd() and stub_device_reset().
Because usb_lock_device_for_reset() polls usb_trylock_device() with
disconnect/suspend checks and a bounded timeout, stub_rx breaks out with
-ENODEV, -EBUSY, or -EHOSTUNREACH instead of blocking teardown.

Propagate negative errors from tweak_special_requests() for
SET_CONFIGURATION requests (both lock-acquisition failures and
usb_set_configuration() failures after locking) and complete the URB via
stub_complete() with that error status instead of returning 0 (not
tweaked); otherwise errors would fall through to usb_submit_urb() and
send a raw unlocked USB_REQ_SET_CONFIGURATION transfer directly to the
device.

A static concurrency/deadlock analysis tool flagged this issue. I
confirmed the locking dependency by inspecting the code.

Fixes: d088fabace2c ("usb: usbip: add missing device lock on tweak configuration cmd")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
An out-of-tree module reproduced the three-task hang in a 5-vCPU SMP
QEMU VM by feeding a SET_CONFIGURATION submit PDU to stub_rx_loop()
while invoking stub_disconnect() under usb_lock_device(). With the fix
applied, error propagation (-ENODEV / -EBUSY) and disconnection
completed cleanly without hangs or warnings. No physical USB hardware
was tested.

 drivers/usb/usbip/stub_rx.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index 0ccc05b76c5a..e1dd4d0f8cad 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -138,9 +138,11 @@ static int tweak_set_configuration_cmd(struct urb *urb)
 	req = (struct usb_ctrlrequest *) urb->setup_packet;
 	config = le16_to_cpu(req->wValue);
 
-	usb_lock_device(sdev->udev);
-	err = usb_set_configuration(sdev->udev, config);
-	usb_unlock_device(sdev->udev);
+	err = usb_lock_device_for_reset(sdev->udev, NULL);
+	if (!err) {
+		err = usb_set_configuration(sdev->udev, config);
+		usb_unlock_device(sdev->udev);
+	}
 	if (err && err != -ENODEV)
 		dev_err(&sdev->udev->dev, "can't set config #%d, error %d\n",
 			config, err);
@@ -168,7 +170,8 @@ static int tweak_reset_device_cmd(struct urb *urb)
 
 /*
  * clear_halt, set_interface, and set_configuration require special tricks.
- * Returns 1 if request was tweaked, 0 otherwise.
+ * Returns 1 if request was tweaked, < 0 on set_configuration error, or 0
+ * otherwise.
  */
 static int tweak_special_requests(struct urb *urb)
 {
@@ -199,6 +202,9 @@ static int tweak_special_requests(struct urb *urb)
 		return 0;
 	}
 
+	if (err < 0 && is_set_configuration_cmd(urb))
+		return err;
+
 	return !err;
 }
 
@@ -626,11 +632,11 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 			}
 		} else {
 			/*
-			 * An identical URB was already submitted in
-			 * tweak_special_requests(). Skip submitting this URB to not
-			 * duplicate the request.
+			 * The request was already handled or failed in
+			 * tweak_special_requests(). Skip submitting this URB
+			 * and complete it with the resulting status.
 			 */
-			priv->urbs[i]->status = 0;
+			priv->urbs[i]->status = is_tweaked < 0 ? is_tweaked : 0;
 			stub_complete(priv->urbs[i]);
 		}
 	}
-- 
2.25.1

