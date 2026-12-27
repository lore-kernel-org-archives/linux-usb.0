Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412201;
	b=ZtwGiBaNRvAmaxchrQ85tt5Ae7ITeWW4A35D/kxKyDuI9eWDF41XTR8f5JE3kyQYYGEf
	 8OScC2vvXQ3C8sKMiKJKFCnBkIfKZU361hgJm9vDl5b66WkFKtn+HcSC+hkAXb+pofGiJ
	 HQv/UASNHmfggOkMC7Tm1rIUz0yQ/ISPMuqEMmuYhHjToN6w6/jwvS/Mxczjy2rIKroYA
	 8d5QFhJE2IlvIpXUmUFEa28Gvjms6MEhWL88B90Q7bx/aavXnc9LDv4eZP247Ehz0CzCl
	 8R8Fj+z7mCrZJ8de4GdiFfLVGt9zEjjMwfhSSRGoRMaQWWaJ6N7kvEhzGieWCXf96ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vdloa/WIoTbLqiXbHLErPhFVdzuueVzou489d34eHHc=;
	b=I9eXrthcd7irRtuHsQaTLJ/coAQ7641gd3Nlnu2uQtkpMEdXbMZsJL6ju8GpuO7eXYoC
	 gQ3nZcq5Y+PLf07F+KYl3/gA1F2A7TkUkuv79ONBL2vHbskeqdLYgwpnJiTrTGmZwzyF1
	 it2WZcDgO9LMxL7goR7x/BNYAo/28fBaI8pm3Hdwvl7S87iAW9H2giFzYmiGdQFomUqCi
	 zt1lM3d2vn0xR/LMLydVrWscKr739J4nufOeACgUvlp1i5UiZ7HrWzqRcQvO0kQ8FaZZQ
	 lHMaogPIxmMd2soMCzr2vH/PJRvOpOKaHW1vqbplys1J+j1z6nu/8VFBMYYW8OkBC3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urhZ6o6h;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7CA606A338
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 22:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7CA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urhZ6o6h
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f72cbf9d45so32724715ad.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 14:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412200; x=1799017000; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vdloa/WIoTbLqiXbHLErPhFVdzuueVzou489d34eHHc=;
        b=urhZ6o6hpnQp+q//sPOVAfoIytjDIvvXiIwbB9+4hss5CaQN/BQ7Jb8efT6cuhisKf
         X/KBap/uBsgoE76bD+IprVyJrTv6ylyLVQZbFMHRkNpcqcloN21d4E8mTVhgWFyfY+BP
         W9cT5/90Iw2+HyeKLc39k7zQZz5975jVDMEuMA1ijOmX0fO5f3lbROe7kTR9KSTrOlV8
         +RPrw5racEVgNivzSZinpKT7jdwbwPwhe+Q34AZUdc3GmTbm0LMtGHlOw9NZapeowdpr
         QBSfHI52wlzEs0vWWgV6GMu19dwpAhXVQXBq7L2Dg9AwFwRJpnF4RwyDNGPkSt2VZt9D
         7bEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412200; x=1799017000;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vdloa/WIoTbLqiXbHLErPhFVdzuueVzou489d34eHHc=;
        b=k5Ho8OslcWTt75VDEYjivkJdzpT5Bvj1KUI4lP9ulJeH1M4W9DV/QsIQD/G5OxiAeo
         d6fBa9WlicplwpGZXuOKjblfPRHtrjddzAJ6Qfu03LZIQ6bCBOE8gD+QxU1M++hc17RX
         PVx2Y/HEaLkzh0Xmnw+DOliWdbewbEboB3kkaWwxeE4eoBhdy1jepAT2F909KlQ4pH68
         R0eCknWVzG0DkNxm9a8NaPy7SRopKE62SXIwIHR+WxGJa7paQzc6zZ9e6m7Rcljvz5hi
         kMjfv8McR9FwIkqESr7O+3ieRO6yEz2Cz6W3UL/g+tM5lCodzu9gxR2qf6StJHRGJAHN
         3c7A==
X-Gm-Message-State: AB4q+uE7njQLbXsNn29dR2zU6jlUbOP100M83jvfxAWXX82X2CMsTGFi
	mGIai3CFOGxjEILCLnmagn6duIQNj+kWVZ4eQpTOPyoRcqVtT6w26HWcpTAkeKdVvu7w
X-Gm-Gg: AZFdTZcxSLqUj5PxByTHVhAsw9i3bwJahPZBHU5ibqfG6Ghw0kLU2Cem9IO5lsJe8+F
	7vYY5kOeNavu5Gy/wGq6ijp9q5EPBmSxYUDghLEs7wHdoehh5EURR8X/wTFL0h5ywlOUqUYyhsm
	+gSu92hPE5NNPoeJ2wRDYXhahFuXMLvRCgu0pJuJLAossWuyUv/pnPs7MbLHIm9+u1KRuEOY2dX
	KQYklJ0e5nKlTbDRu4xsDSCG/3ruFIoGf0yVZiHIbQ1KtDQqFIYz7Vcq02JocQQstcnbQ0rAf/B
	QDl1ep13NTsoaJBrOVuY0qEFF98THeHXJlZapYy3AHoeiqjsGyrgss4f8+nmvq1UrSD19EB+uPs
	acmgCZ3zmw8Bfh+qDHoCK1vzJDpS1+h8c4tVL+X8cATxfUXKRCIkTlGq6ssHuJmLVQlF+Fdp9IL
	+aqATCrLJoxeCVGefVXwmUY1OBG5K1vH6f8NURpfEu13gKfm3YpxEuUtYYPJK3/5xLBVFis8HQB
	mWzVODNispuhVaLEQbGZCPHhAyrLYJ2FL79rSXs5jyYwwlbIv2LXR6buYdqNI60S5P3OLwTkYy6
	z+WYSfUlFFEdy3kiC5yALuDqWEMgcWnTwi6I4SvwpUidPcg=
X-Received: by 2002:a17:902:d2c5:b0:2f5:6772:bd8b with SMTP id d9443c01a7336-2f7721483d1mr138855975ad.43.1798412199906;
        Sun, 27 Dec 2026 14:56:39 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:39 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: [PATCH v10 2/4] usb: gadget: f_printer: return the read request to
 the free list on disable
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219812.1023.16440700564623393283@gmail.com>
In-Reply-To: <179841219812.1023.10450969136779101254@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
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

printer_read() holds a request off the free lists while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers, and parks it on
dev->rx_copy for the duration of the copy.  If the interface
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
took the request over.  The copy list in 1/4 narrows the window but does
not close it: a copy that ends after the interface has gone down still
has to hand the request back itself.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
drivers/usb/gadget/function/f_printer.c | 15 +++++++++++----

Runtime, on this text: none.  The v9 letter carried the receive-side run
below, made on the v9 text; this patch changed in v10 only because the
read side now copies through a kernel buffer and parks the request on
dev->rx_copy, and that path was not run.

The receive-side run on the v9 text: host writes 64 bytes, the reader
stalls inside copy_to_user() with the request it took off rx_buffers held
in a local, unbind starts, and the fault is resolved.  The unbind was
blocked while the copy was stalled, the reader returned -ENODEV, and the
unbind completed in 227 ms, after which three rebind cycles completed.  No
KASAN, no BUG, no WARNING, so the request this patch puts back on rx_reqs
was accounted for by the unbind and nothing was freed twice.
 drivers/usb/gadget/function/f_printer.c | 14 ++++++++++++++
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -618,8 +618,18 @@
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so the request is on no list.  Hand it back to the
+		 * free list, where the teardown finds it, instead of leaving
+		 * it in a local that nothing frees.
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
2.43.0
