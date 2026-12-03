Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300177;
	b=c57TaxFPNkScXVxAScHD4OmxVFM22vw+tCVwn9c6pZZ1hpd9JOhlx/tQasrGqmRvIiuQ
	 RRiRXn4NyhXLklGj3pTjrR1e8mZJjC+d/m2JMyUNk/a0ctldNO9Kmw95LylvHldjF10jK
	 ixdTZnaPprUwAsaeOBWfPaQJtP8CqHuWZg/JZrWjPevRC1zqEOZql7b+02UnH7yzxnvuz
	 8VP0y3oG/9GX6x4C43MpEdcAoTN+S5qvIKv1rUPsCBpcaKz7Cj5xoZ4gS7eEAyz9pJGBQ
	 GBXZY03rDo8WY+8W9UZHOE0A5pgzOZDutvt8gPca1793IJBZPclfQC0D8tloNILMrtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsjT/lPOYdSINJM4CvagOJaJ02DVgUBJxNRI/T1I8uY=;
	b=xVcuWLs+Xj/GByPToO9X0WV5O/udqCak7N5MjFzpTuL830q3jW9okLgjTWp+Vikve2e+
	 RVbNr6fAMbOeFHWs7nMWKLE9Q7ThFC4TfAyOD1Aa4Z3aIPZKR6XHudkQBtorjLXca2T3C
	 V0tPZyH5IWk9jIQ4Sd2OUe3R3MhajzNKYCGJf4Oq+pGdiDoyTBpBzACOZEEbJLvMSgI0x
	 bhEG6vTb4agJd/9GGFBixMrZx0Vw8J7ApmeuL/UcE4EkM6GKVjpWDljuEqfzu/dHj2UkM
	 FjjkuolJQE+7PLbSPJX/hKShVjn99vWIKSBe1mfSbc3Ju0djlsdT32nBSq6Fzf5zhyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0p9Dd/Py";
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2EC606A698
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 12:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2EC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0p9Dd/Py
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bb5b21feccso29349785e9.1
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 04:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300175; x=1796904975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsjT/lPOYdSINJM4CvagOJaJ02DVgUBJxNRI/T1I8uY=;
        b=0p9Dd/Pyk1qCazTbtgpdfxc7ThnjBLLMIQhAGEbSthlVj4byjESc3b6TxC0zQbJaRY
         NUyUwIRHmsQLhDZHUN1B++9vpnlHqxEOJ5RCdYI6iIxvfdc4MhmM34NSQRQpIMB3yG1g
         rSAMHg9SzBFPpodSPYvd+RB7+w6zCXOT5SQRGtTaWmRy2D6Rr7peSH1ctQF6QPqzyQ31
         o5hHUSOQMoV/vEi10xWF1stq08lTRKfHkj2y4N7+sswvnxsjXHgpjQ9tMzE3+ktiHy5o
         ekLQa91g/lyAhgXjclbnA/KYKO5Ouve/GtVzAMYbTaBtMcYO/0CjLTKm71OVT3QQSGzF
         UADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300175; x=1796904975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsjT/lPOYdSINJM4CvagOJaJ02DVgUBJxNRI/T1I8uY=;
        b=KszhPYIfJOxW4NhlGoCtaeGW959/2ufIeIwnYP/AKpgtg8iZ4hAO0lZpU03YqQCiso
         QYjNm4zXwvpNff1Wm9p93juXdtMBc0D68ZzQsBlIhVEvOVAh1l56zTmlWGxSBES1eyoM
         vFz1h2NVnke6n95loTurqO4NWScVmtzQXwim5uD02fRWHfO29N5pC7ZNy/o1uNadjxei
         QW6iqi5SCsOKEiMmmB2PX8S5qUWuELf6vRT2buGLR94gPBbnzBODUAFBVPh/Ya9EHR9c
         5RxFUaxhjwqeUiWtgDqCdf3jo/E3c+Pnt+4DXgOURXDjCTaESLzSUpOsHlYlysEJGfxj
         2ggA==
X-Forwarded-Encrypted: i=1; AL+hErF3GtULFMOM5DRJb2l8/s6IM2fm2hvRejHpthTP2brcnHHYBRxaN2fKbrtpIc0k9W+wIPhUTGqc+vI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gGZqmYhzb2CfuCpr1ULnyeAhOBlJefsi/ZGdq+6I/cb9895iT
	4bmdUJpVSwqAFkcL9MM+RKK/JiSWFG/CBvinzyafyPGvTDnMXM0i4wEI
X-Gm-Gg: AZFdTZf8LFd6zcE+xsKVKmjdpV/gcK+wp0IrrAg9ZX6a129nfcm6ZizP34xsdc4BH++
	GDQ+aGmnsmsyfzPIAgnHkyKXoViYUf+GVQyXRJLU7YkvI7O/1H50ZTiQpUvxTLTobjPJdUdvj/P
	rmmodoVmIUBSOZCXRc1+4nshjH2uKHy1cGm+CB0BwKfSRWkwfKyvbSc0Ze85Xjen3qF/RAgF7sD
	QtneiDtLNsprYWo15Og19QqjprL2CDqpWpeBoOROJGf5g5ksa2ifL2q8jLCJl0sc/1RrjoUmm/B
	WCZVZuuM6Pnt6cy9jLAla5e6JdpEyIDS/lNCUQ4zYy7z57yE2w0zp27y5BwS7x1GGsU+DNqlUlg
	r/SGVAmB61VkvqdIOFdqCeduo7syE80dnXx6P2NVZ6melFEHkImAGMNKYYI2ylys8AKbM8GxeCB
	Nsdtoh9hDhvdwqorWDhXumgwHEWWlwFO+xPASxX5ZlVfaRDDUf61fEtB48X1H8inhXSZ1A1FmL3
	x4S/mlcRB+34VXEl93X57Ov7M4gd9sJABELZS9sLIPIaDaoQqCs6ku4m9SiYJrn409OYxBJq5Hk
	vCgQGAe/Ow61lfwxYPzpiL0zQJ9MENU=
X-Received: by 2002:a05:600c:6296:b0:4bb:c0b7:6caa with SMTP id 5b1f17b1804b1-4bbc0b76d2emr265741505e9.7.1796300175043;
        Thu, 03 Dec 2026 04:16:15 -0800 (PST)
Received: from fedora41 ([2a01:e0a:1058:7c30:e315:b955:cb8b:b86b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm288847515e9.1.2026.12.03.04.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:16:14 -0800 (PST)
From: Timo Joannin <timo.joannin@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>
Cc: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	Greg Suarez <gpsuarez2512@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Timo Joannin <timo.joannin@gmail.com>,
	syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
Subject: [PATCH v2] usb: cdc-wdm: fix double submission of URB
Date: Thu,  3 Dec 2026 13:15:57 +0100
Message-ID: <20261203121557.249197-1-timo.joannin@gmail.com>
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
because wdm_int_callback() left WDM_RESPONDING stuck at 1
and service_outstanding_interrupt() decremented desc->resp_count
before checking the bit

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
Changes in v2:
- Add comment in service_outstanding_interrupt()
explaining that we're protected by the desc->iuspin
spinlock for the test_bit(), desc->resp_count decrement
and set_bit() sequence.

Compile tested only, there is no C reproducer
for this issue, and #syz test is still down.

 drivers/usb/class/cdc-wdm.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 7556c0dac908..d49cb8d74128 100644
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
@@ -491,6 +490,13 @@ static int service_outstanding_interrupt(struct wdm_device *desc)
 {
 	int rv = 0;
 
+	/* Don't submit or consume interrupt if URB already active
+	 * Safe to separate test_bit() and set_bit() because
+	 * we're protected by the desc->iuspin spinlock
+	 */
+	if (test_bit(WDM_RESPONDING, &desc->flags))
+		goto out;
+
 	/* submit read urb only if the device is waiting for it */
 	if (!desc->resp_count || !--desc->resp_count)
 		goto out;
-- 
2.56.1

