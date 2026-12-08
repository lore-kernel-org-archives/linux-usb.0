Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745992;
	b=VHd6iexBljU1ZqsRru+Sxc1/Xjo3aXeZvWIonyNrsXyD33viLv89sQ5T2yAHAigF2Bw/
	 /hBq6Hmmeua5jZtwWuzvtRUU3Acycn/1IxM1ND4IjOqTnhHSYifUHCgpRSY3NQC5u6C88
	 w6HjF1LnV8yYM3knWr4+Cfu7D744WOUXz9He/vfRqp5QGXAAn08JRJEeqSgxdH/0PrNqt
	 XVbp9rplGfd420tojHQxreT/UBz77ozKf/RCSZjUjLH9TVCUQfk2UjPplriH5j+nxoNJ6
	 XwG6McgqQtRLN3MWOg5CqjXJRak1i0FTnGMO+5Ej2QVyaEMdMsUjFKZHfNNWAK8miPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
	b=pUJILusaTks/0lI4Mf5dTQk4udCdlh6jePS4Ua8T2qgRDkDaX/8wKQVDEd6e4/SrZpA2
	 1A6mNfzFZoM9gztRFBC26/RAaNAEXIuUN4hJqzoS6037nBXvRVjAIuYzY5g+RtdxIxPFn
	 TyZqk04DLdTsiF6M/A2FcROGiRCCmr3OCXYBfvibzxveHvdoGLxEePOrvNXhmJB1DLPt8
	 RG+Z7jn9y0UPGgMnrU5gKslmvvfEbwk8XFtGy+cFUkX6n2/F5QO+H3ecROzEMYeico2PZ
	 4YUf8CGlDKQqn/ZjtaG1Wkn6w9anvQVr2WqdT8efE+yrQWXHsmNwoKtEc2ON/uhDlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XetNNWAS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6146606A6A2
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6146606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XetNNWAS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so48507525e9.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745990; x=1797350790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=XetNNWASkjKmjy+QI79D7lYcQaiQbPiobIryEnes+W4E5rMMsI9577FunOjze1djWr
         jaABwmDrzxlM3y0AHfjiZdC93tow4dHYj1P2Mu9nr4UA/e/yLtkbKMkpIC8JFlu388WZ
         5pVIMJ5LQVl8klCh7Jggcahj8H4zK40S2VzCfHatfu0Sghl7egmzdSUwUiBNhFCWppkA
         OkKlxaNllQEfyg6IYkHwhqkAwfP8A7n2X7San78TjKt3SiZg+DYCKCOEzSxEbLszv+5h
         A1/3gdeq5dtk/R+5+X7XHSCEwTK6iGeslD/m3kwVXSYuoqF6uR1VKorXGYMmKjQ7P/et
         e7/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745990; x=1797350790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=wFEdLcG8PMZiGKseTUxiryN4IsPLNNqK1ynIl7lJmWFaEzOGGBVLGUANR1FBcE1qid
         kKzQVFCJ6YtfeGSPovBkGNG7+v0p8HDXjB0jsf1DtOzoxSzyVnQVP32NlRZB1Q5D/zQb
         leH6NjJ6yl4nEBwVmQunh4LhkVKgQYYi2r1A82qZs1KRFB9xLC3OOVpoHM8QyKRdPefh
         mkHYLFcwl1kJdDc9w2cpua8j/IPxotG+jRk8x6o2aMeRUEHGPA3PoJP7IcrKmRSSJU0Q
         U2qH+1Sq0nj5muKimU0F+O958Y55zanfie3C1nJexYIuyMnrGjguKox9fLqNz2I6dLn4
         NAMQ==
X-Forwarded-Encrypted: i=1; AL+hErH9LKnsZKvZavE+q0N83ey+nqNjSRICdQgOssiHGP7GiMUEr62jCkGcXu099BLTDLm8FgHnlf/QdtY=@vger.kernel.org
X-Gm-Message-State: APuU4Z80Mwoi7r1xlU6XxTmzAUMZb/+rsMWSJ09Bzl07eeSPlybM9Ehb
	9pZSOhM51VGKfJAX0R/vbR/eYA4ZhUZs1QEKdsEajRCet+NAxj1HoPS0
X-Gm-Gg: AZFdTZfgVFd72EuErx4Ho1kmDWk+5AN51vF5KYfMNxHtKXqSrcVE2KcOYEH1O3WCMZT
	kHSjdKlCOpumNZWnFPjEl7NLxqjztR/aF3y0ZxQZeeN243VGkurvPShWye+XkGxYAMV+fski6rM
	ukBHc5I6YDQcMaNg38Z9DXDWMCnstVC1iuhlJBGXcTJTqb0ZvBTwofR7GT6JRypb1IRzbSTqA2N
	dAX4LYLaiZsDfn3cj/x55tIHOhOKpbShnUE618/QRkSmkEe9FsSFkGrMWYo3FgvskPETFyPXfee
	+FBWBiP29230GkXuxoJXBxGN0Pf3JWibpKOIFQXc/tstnBJr9mf03NlbRtWUc6izm8pNPEdcKxj
	r2tIw0wjVEhXllI6MBWPF4xAEMKZUKO4UfNqJPsYrw1MgBOI4KXWphUu/CzRox/j5NEpxf0L+Ez
	zvHpMN/Y1UvRJ4mVNWpNNMINQvZW4BSud9ljjQqGE6SycdNWfRhkKTPCYj5JOL7mFxAc0Jbe1bo
	te5rXCiypRfomB3TxVp+BeeEA0fwya0+NUjT1cE745GksMNcH0tIhsEIV50lIbfBe2j/CGhccdR
	DTSvGupbhjo/Os+f+aUnTkKqeQEVSsM+WMkJkyr8LYuTyrEcbIAFIrwqj6cksPcXqcg3en8SUU3
	s9DJ2abPX6NBAXAo+mA5y/gH13+yrAj8a+oXLYIUFi7/avL4+8S1Z4zpvebH67QOKoDBEcJkuyT
	sIvzqcLz4tCSyjPNE3r9nyvHihBowooHzOZXszKv26Z3VkILeBdLrwl5b1yhPe
X-Received: by 2002:a05:600c:3144:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bbeb84ccdbmr296654965e9.8.1796745990212;
        Tue, 08 Dec 2026 08:06:30 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:29 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 2/5] USB: cdc-acm: poison the read urbs together
Date: Tue,  8 Dec 2026 17:06:23 +0100
Message-ID: <20261208160626.17200-3-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

The 16 read urbs are poisoned one at a time when the port is closed
and when the device is suspended or disconnected, and each
usb_poison_urb() waits for the host controller to give the urb back.

Use usb_poison_urbs() so that the read urbs are given back together.
acm_submit_read_urb() does not log the -EPERM returned for a blocked
urb.

Time in ms spent in acm_poison_urbs() when closing the port of an
ESP32-C3's USB-Serial/JTAG (60 closes), and in usb_dev_suspend() for
the device during s2idle with the port open (10 suspends before, 20
after), median and maximum:

                         before        after
  close, xHCI (Intel)    1.6   2.5     0.37  0.45
  close, OHCI (A20)      17.0  17.9    2.0   2.1
  suspend, xHCI          1.5   3.1     0.25  0.42

On OHCI each urb waits for a 1 ms frame; what is left after the change
is the control urb and the read urbs given back together.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 666969ffd..f076de825 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -155,8 +155,7 @@ static void acm_poison_urbs(struct acm *acm)
 	usb_poison_urb(acm->ctrlurb);
 	for (i = 0; i < ACM_NW; i++)
 		usb_poison_urb(acm->wb[i].urb);
-	for (i = 0; i < acm->rx_buflimit; i++)
-		usb_poison_urb(acm->read_urbs[i]);
+	usb_poison_urbs(acm->read_urbs, acm->rx_buflimit);
 }
 
 static void acm_unpoison_urbs(struct acm *acm)
-- 
2.54.0 (Apple Git-157)

