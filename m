Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245483;
	b=xdH97LrlHU+cMNG6aULnc6rQMvcFNtGhto0K9sxv3juA2L1mzrVBEe5AJEXRPQ7jqOca
	 8Zvp9L30ofIsJVOaKma4h5X9M3gGndyK8VKzV8AqD7qK555kIqsp4o4yGWk6UcPj8qJgV
	 ZAcO1E0E9xulAcYZ9idtOE9xBYqLqOEFRrg8CAlXzMM0Hyh7WXp4i7BXCqlw0S4e2eVry
	 f+7i4Xv5tBHfL2i+dlEpcw531kRTv7/3lHzgJAdfFYWUhB9Mdg1pOBlFsRK2hvWtAKlwX
	 kQkCe0lDp6GITL40xwzLiA6/T0A3kG4fDUmWwQ2TRIBSGZ63/X3zmuOoGmwbu/8iCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XYRFmB3aM4IEEMS+C6Qjyy0Zds56tcsF6ict1geDT4=;
	b=MFz7HRKJ3Ju37ZaAZXMW0pXO05Uq9AiMKSKWk4Lf5y2PWh+NWYC/nVLkWiW3mNHDwoNj
	 +WiYVx/Z0GbzdSAlz3jFmNc6gOhkKgUtHYLIuuX1zdAqdD72y4aAt1iK/xU2SP533C/lc
	 FJqPlEFo2O1f7PKj8xUXongV3IeUo5p7TAUoa/d1bl5ZviO36iiHqarNGbRpKcJ/0QFMN
	 Q1eloiXaQbsPty6aL+HylrRif4Ypfnfo0GIUp9mz9qpFTQKE/iCBX1zMXn4DL2GmUBv0/
	 19B6e7FVObHVty+dQnW7t2p9/jdrwBqKLzJZyNaTeCNAyaqQFXQH8QPpI9VDCAj/yRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5zg1Qp6;
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D2E60A382E
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 21:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D2E60A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5zg1Qp6
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbaf2d4996so21258845e9.1
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 13:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245480; x=1796850280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XYRFmB3aM4IEEMS+C6Qjyy0Zds56tcsF6ict1geDT4=;
        b=h5zg1Qp6zbX0kcCHujRQ7kXny1MBu9amdEV392ZXEtFfpfx2juVAGi1ge1QQww67IB
         j+YhUyaJR11MuG/9YLU5PyoDhq9Y1/SD0ZhOXA25uH5XoK9Ge6503a607YO+69s4qL/G
         ELl0JIUSFqf7IxxswbByrphibwT9AGo4hTDc9mfcMSgJfoMhvQZFwCOyUtGu+6dKp6S/
         qb3vhSSJQaI7mk++/zh2YAf/3dkNOx+UPbaXHF3QEgZa5sZTuvTWem/mjExN/vkxO0tm
         P+8FZZnHDqWC48ngUMETC+qaFt9LDq0NRYjAg4mq18sYfVY4N5W3UlYy/1YOu+seGXj6
         MLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245480; x=1796850280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XYRFmB3aM4IEEMS+C6Qjyy0Zds56tcsF6ict1geDT4=;
        b=qqmczdkSqyX11ga/LtwFGeEsIrtrQ9ka2QLhzgwe6x5bTMgrdkkq1hakaCC+qIoRTc
         aeuc6xT9rjJ30m9UsPgaSpS9qsoZ56k4krRbN2hi7Oqg1G/dycH5uRFkI8opIpAEvQRW
         8N08ko0b5SS9KQQGXcMxIvBZQXzB3wTOP8ZZ9//55FSaLKsCpdiHu+Xr2qIzMPlskVlE
         2orMMkQzRj8Huw7yH49kUcsxoyVQFMzZ7U/twHLfC98oyB04ZWT4wkfPu5Pm7afCNgv4
         eQ1mVmvgPIFsVvGOskY0bcr0z3M/r24ZpDss6zj2ba6SGBA3gqQU/ceJHs05DylvwW7z
         l5bQ==
X-Forwarded-Encrypted: i=1; AL+hErEVVQiclbuzMO4UDcPvfvgQySMFqrbQ2D/iRlIgFpuAptP9xSVRrdfJ39m00mXdGlLe6rgjo5q7iF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YL5clZzZeIjaNjK7ywsaZXhagiwqMAqBljnHksy/nut8YMCNx
	JTZJNDiDcsn8Uj1Dn84el3gRUNmWBBKu4fUGZrKM4Yszp2oTjaVEjI5R
X-Gm-Gg: AZFdTZdKi/c2ZoF3ZS4uH16f+sKxe3GTsfnf85hMB7MJDhn5LVSdRgiCREDrbmM8uIo
	ei70+c7ehn4wYS9UHvxW96j5lwKxyvm+cLbFYk3VzyKSMjkyxdXI9e+T0yg0M5rESwqxX5to01+
	fQ6z7Z3WTPm2RcJEO8W9Hx47aaU6gjWLRWTkucDRaNrHbupVLQuspFFZQ+mZ8W+bXrb8pnNgZGl
	nO2qVtU3CAM2Kirk57R/ST2MLPbCWrLYVd2rfzWQLZCQ3QoWhwn+WJbxQZlHnYjod7Fsr84aLol
	u464Ow68SLGR5AbHH+s1BH/swT6ZfLM0MtXE4gbc3FeWdWMd9Of9ehTCLWly88J2dEde6P4G+Xo
	smy7b7oEMrnJJGQjm7D7jCOA0RQ3GeuuBvMHdnR/ow7C43xxvu6vpLXBAfjSbjX3jzj8ik3kUS7
	wDaT1rUawFePEB6kl2SHXaHzTn/Lp5LzjNbYJAOtMUFnPMjUn0UH3gbtKUDVESqA96a4sNHqvye
	tZLIm7lN8kxzk/GcZIzn8B5E9oHpkv/sXd8XAqmuL92w2k8JSkV6oZ5H41jyodoQJaisoUnnDIx
	ZKU/Czpgk8iNe3HhjJM8n5akkw3t94M=
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr414083845e9.12.1796245480087;
        Wed, 02 Dec 2026 13:04:40 -0800 (PST)
Received: from fedora41 ([2a01:e0a:1058:7c30:e315:b955:cb8b:b86b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm14796775e9.12.2026.12.02.13.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:04:39 -0800 (PST)
From: Timo Joannin <timo.joannin@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	=?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	Greg Suarez <gpsuarez2512@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Timo Joannin <timo.joannin@gmail.com>,
	syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
Subject: [PATCH] usb: cdc-wdm: fix double submission of URB
Date: Wed,  2 Dec 2026 22:04:31 +0100
Message-ID: <20261202210431.242596-1-timo.joannin@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Syzbot found a bug where "URB submitted while active".
This is because service_outstanding_interrupt() doesn't check whether
WDM_RESPONDING is already set and allows it to resubmit an already
active URB triggering the warning.

An earlier attempt to check responding in service_outstanding_interrupt()
was reverted in commit 1607830dadee
("Revert "usb: cdc-wdm: close race between read and workqueue""),
because wdm_int_callback() left WDM_RESPONDING stuck at 1 while
the driver wasn't responding,
and service_outstanding_interrupt() decremented desc->resp_count
before checking the WDM_RESPONDING bit.

In wdm_int_callback check the desc->resp_count before setting
the WDM_RESPONDING bit so that when desc->resp_count >= 1,
we leave WDM_RESPONDING unchanged.
In service_outstanding_interrupt() bail if WDM_RESPONDING is set
before decrementing desc->resp_count.

Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=eb8f169da355a394fe04
Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_RESPONSE_AVAILABLE notifications")
Signed-off-by: Timo Joannin <timo.joannin@gmail.com>
---
Compile tested only, there is no C reproducer
for this issue, and #syz test is still down.

 drivers/usb/class/cdc-wdm.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 7556c0dac908..87de4e7e0196 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -252,7 +252,6 @@ static void wdm_int_callback(struct urb *urb)
 {
 	unsigned long flags;
 	int rv = 0;
-	int responding;
 	int status = urb->status;
 	struct wdm_device *desc;
 	struct usb_cdc_notification *dr;
@@ -311,10 +310,10 @@ static void wdm_int_callback(struct urb *urb)
 	}
 
 	spin_lock_irqsave(&desc->iuspin, flags);
-	responding = test_and_set_bit(WDM_RESPONDING, &desc->flags);
-	if (!desc->resp_count++ && !responding
+	if (!desc->resp_count++
 		&& !test_bit(WDM_DISCONNECTING, &desc->flags)
-		&& !test_bit(WDM_SUSPENDING, &desc->flags)) {
+		&& !test_bit(WDM_SUSPENDING, &desc->flags)
+		&& !test_and_set_bit(WDM_RESPONDING, &desc->flags)) {
 		rv = usb_submit_urb(desc->response, GFP_ATOMIC);
 		dev_dbg(&desc->intf->dev, "submit response URB %d\n", rv);
 	}
@@ -491,6 +490,10 @@ static int service_outstanding_interrupt(struct wdm_device *desc)
 {
 	int rv = 0;
 
+	/* don't submit or consume interrupt if URB already active */
+	if (test_bit(WDM_RESPONDING, &desc->flags))
+		goto out;
+
 	/* submit read urb only if the device is waiting for it */
 	if (!desc->resp_count || !--desc->resp_count)
 		goto out;
-- 
2.56.1

