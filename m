Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284052;
	b=XPvszWwlB6k9BAcNjL1J9YjwHT9KEBIwCTzlBppHvxk6/BJ+GMvr+8hJVKIzy+WZrSlz
	 Imh63+YRuajPR2KHZa6bzKmpxB5PnVfBD660fGC7BEuU2hMcD0cGMOXBGjYPt3HHyqi58
	 /6iqe55Q2RVwxsfix95WkYIGs9G+2/qo9NgylVRpF+L1Dsk1b+Q4pcVzug3B3fLnAGlFE
	 kos+Bn4OZGCiXnua++veRGu4kj16fELLP60AKwM5Sx1ko6B/TIUtdM42/u7rKNqR2d3pp
	 QE/0CJNZCL/yjcU4z7RrYSI2YiIuGbyu0nj4mkeQ52xUObLUGsANvAgrLzdZ5iSMTAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mS0c6iLp/eSDAhP3qNZYL8Tr6/koIvoM4wu/SSP9dRk=;
	b=Bjb0mCEkX5nxbwFMLEFkPWcBRs36olMy2uOAIYpc+pKGHMc98QgKcMpVVlVTOlGfitf/
	 pjdC2TkLGT6JlLX1nGMqqXfVRERXMmWA091cdGfE2D5UZDqdzroDondKLBNH+LyZ49ODv
	 IPo0Z4/MFI1dhJHDmJkkgjNIhQAQ8sF+y/i7eXHnKHx5Qc1QbTp1i4vziq52vUDpytTd0
	 AYsTMOeq6XDA92w5L6qiV+mdWiPyTc2ESaI7V1moViJSBDKecs5tSujFLAAX7+Bhud4+m
	 05RlKmvfigkRJvt3r/VAAbyuMHiqQAP4XEjIm5ibQS0UEfL8n62w9DODap2kmGpkFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9gCpyj7;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E05C606A329
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E05C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9gCpyj7
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso2652971eec.0
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 03:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284051; x=1798888851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mS0c6iLp/eSDAhP3qNZYL8Tr6/koIvoM4wu/SSP9dRk=;
        b=F9gCpyj7S0fCQpmtX+pkoSnMWRkHPrJtqfJb0WhvGP+q41hMjCEA7ZHR/4tqVbVqHu
         fcN7pB4NlKGQ4R8g2hLxuJVtS/Rc6WyFWR8f5Y8lFchUslcyQ1+ER5HfhYBhjaNoiKqm
         KLPnGqw1mPijn18cgtd/+l2t8FBlyWf5N+QWLg3D0bGhxORlQUkXxqJy+e3/YEiYm0rl
         2WIv7em878e2sBAN6esZbQQzJINBHc5ORx1aAi1HYvUF9om0pw+pXdAkDcoCjUOTZqrZ
         MYI/C/LiFCx9EPHMU3HXeW5rP6KST1CvZcTpVIVzmXEganfaGho8a0rt0Pnv4J0elPS6
         nDwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284051; x=1798888851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mS0c6iLp/eSDAhP3qNZYL8Tr6/koIvoM4wu/SSP9dRk=;
        b=e/CnGY5urFlSlGgv+EvnCfcwpfGIUvXv0h8s4++3Bbq8HfHlEZT3B5+SmSz8NWBFgp
         kBmkBSwH/mMjzcP+0M074ivyDB1HOZ8Bt+nlgv1Qfk9GUQsIJLoUc6cuB8Kp3J/udBYb
         QzUrFg6wkqJdLeCKXFzjg58GqMIR/ETqyLvu5MP3dOQTH33Vq57NCgR4xe9xtB9ZyDX5
         CPwbuwC71AUXuJRn791qzve4UUQrZ8BiqeLbqFH4jRvEfnf5yvdx3bfiSiwoRP3Ol9nb
         MxYwoB2AGWejslnuyVaVYT8cyBUxIrkcEq9eK1FiuARdmSL4O8vSb7FA56y0SHzncmK4
         h7+g==
X-Gm-Message-State: AB4q+uGs94qi96Z9bnKKcXAQfCSZ/IyO+0eVCSuYKV/Lit7ltcq3R2rB
	FppH1EXRw9XeP7kWxa//EajwjbMK438sybVRRQo4MrEvWp00nj/2EFdBNHhWrA4QKKwp
X-Gm-Gg: AZFdTZeEc8QxuyMzY3zQ9hQ2fo3nYfH0uS8Puzee0rJeJ6WkVMge4WBkQaLR0md1rs9
	QRp0WtZtnsszSQnddQDciyDOrfIZnqgKxCcb8oixGDg5XBIbRaTFqVacre3dJ3MA4Qi8S967yT7
	vJoCXHlTp9HMQoVFAF3kQzhpuit5cEWvakKe0BJEvzBO/ZoAxvZW1b6kuNfAY3fle4/NBJ+SDDZ
	D2sUGlc9IE00pJB7MtGmljt6KbNocnW8j4r/qN7iErDMjlSr1XX/hLXRc6JwqEjdXxs2tvDeT6y
	uH9Il2bG7jYazjLc4XuSjmqlRNHHwIsZwHAQCF7yKvBJcXz5PgQxE9ycg0/zVyk/Jeml4Iq+Q0J
	EGjjPWRcxn+gA9PL0fQSxhcDP+eV/m10xZEEgnMilXN4nxjZ2GmVcKR78LNRflHe2ChLiYiON3w
	pqlx8ySWt/0cHkephLP68vIr3iYzSEAX1Eja38pcMGymmdZmSO8MraV05VJpQyjQFEniob7QfJX
	udVl1U37KHPkFH1tkkpCgf719kN5IzRMq/IiFc4uaWD+RuTLzesfFmR9jT622lGTiy/aF1+gytT
	N6h8wT+PTJ/D9kHX1R/oQaQvzUuuoy/lUp5pCLtuTMH06Q==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr19968522eec.14.1798284051144;
        Sat, 26 Dec 2026 03:20:51 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm35858232eec.29.2026.12.26.03.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:50 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.9794-3-zeroxjacks@gmail.com>
In-Reply-To: <1798284044.7704-1-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printer_read() holds a request that is on no list while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers.  If the interface
goes away during the copy, the reader leaves through out_disabled with
that request still in the local, and printer_func_unbind() frees only
the requests it finds on a list.  The request and its buffer are lost,
and after q_len of them rx_reqs stays empty: setup_rx_reqs() has
nothing to queue, rx_complete() has nothing to complete, and reads stop
returning data.

Put the request back on rx_reqs where the copy loop can leave with it
held.  The wait before the loop cannot leave with a request in the
local: it is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not.

printer_func_unbind() does free dev->current_rx_req; what it misses is
the local, because printer_read() cleared the device's pointer when it
took the request over.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 31e3469..8febe73 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -558,8 +558,17 @@ retry:
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so current_rx_req is on no list.  Hand it back for
+		 * unbind to free, the way printer_write() does.
+		 */
+		if (dev->interface < 0) {
+			list_add(&current_rx_req->list, &dev->rx_reqs);
+			spin_unlock_irqrestore(&dev->lock, flags);
+			mutex_unlock(&dev->lock_printer_io);
+			return -ENODEV;
+		}
 
 		if (!copied) {
 			dev->current_rx_req = current_rx_req;
-- 
2.34.1


