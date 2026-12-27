Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798362564;
	b=pGoa5EFQv+OQSQZYkn9f/vgAX05hkqk+dIEZXLihnls1QEjkkoMetJqTBB2/K8V0eX7U
	 xkT3fGOE7WoeWiErvN495ycrz6BZ7F1jupqlo27Da4Y83uezpTRWWFfoxMM2cNsej3gsb
	 dbKxz3rZBSdTJv7L5dQjcr13705hq6wkLaNe5xlEIOfWjrjlarrc85+l8kKs+hauYlIPt
	 42bP7hCGRYi7m3285LcV+ftqWwixgfpQvOgNg2DsbIN7ODXU02dXNwI0qWz117zjqfNe8
	 ncngs76KjsvJQ/YrOMLVIeyT7IDRYJ9ucUZMxghn+EHdWQUeHMbZXdDOF/AJMbGSDbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
	b=gpNGJTrwCCrwmrPby5V3cQySDygXaRgrr3ow8o+Jz5yQZaS51UdJYobP+wD9tz0X3lGz
	 4fiISnqjMDdW0a6fxF7z/Td6HEY2dbZNcTB3rrrM/df3s8pvULsfOrJ5c127vZw8GhE4z
	 1BvUQE96w1cPWKSVxjTwmsvNXqNjWFI2EfcLeasLfNVU1X20tH426ycEtcqYLPajpxk28
	 hYKYikEv3kgDFSCEkqoZ9OZCpPnGeSVEgSP2Ow6UgakZSzr46hOUA8etqt/SEhYONgrla
	 9Nq4lXc7tmCvsjaCfCe3tZfuR/8L3tJ21+HlFA6aK1PdQr6eeRIAFZtNN6uTWTitmHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5ZarmaT;
	arc=fail smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE9B606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5ZarmaT
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86611ce2fabso2807176a34.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 01:09:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798362562; cv=none;
        d=google.com; s=arc-20260327;
        b=GdZ4VzYHbLHQsyDoSn3MvTB6Sh0u2/KnbGi5c+BdmyNXJtmwYi+Z+PZe5lMTom7ag1
         B2EsR0gSzUE7ECuNI3pZzv1b7eK/Fw3sw0762CbxTiIOVboHw2kQP+DMhoo+SFdtHMoz
         KhUNi7lQNXXQlTcNnYfjlVyo0+KUd0zemzecW24DeI6XO5zToUcfY3c+vAkStZQKr5R6
         C9m2SEWaOsdF8bFZ/l527n/sovuf+2VQ3999baeVDucRDLyDexqVGshyzZOKUZ79vvoW
         KQY92cxd0wtSlxC80XV3biiLx+qH8AhNmovHwE74t9DrPTbgPpoBCTfEOz77E1IanCxW
         LGZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        fh=uo63eZ5aBs1dQC3Mt8W5U9DfSnvGNFkl2qreCpWhraY=;
        b=OaVoLNoUg0tDu07mA9ud4It9vCZ7h2tKJbSRy0et32scariBYsPmd4DpanGVvinQGx
         deoWFFVelmvw6HlGtSbEgTlyZcl4kenRrLl6n2/EYJyFZPxEXUgbCpiuLn2HuYmh1T2V
         EKyhLJ2t8A0b+1fTI7ox8jZi0MyqEEU8OnI2zWfcGQd6NI4XhWwWtKi33qFd9dm0yZAw
         V7NjuWJwleMB7Nx/TACYlWg28+x9NIQLwTI4oh+BcVWsv+5lQ/hYDuzxGMh1veGYljun
         qGxsLc7OT6/NlDzQFfsAdgv0A8XF2o8uY3vMQPF1ACY7rkoEPb9IGg2LyrgXeMIHnzvw
         L3hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798362562; x=1798967362; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        b=Z5ZarmaTf8v/jw3R3WST9DbFXRcJSWcDPlAV1VvLqRnVG4o439OIo/IP+0rC726zAY
         bPzKjfB+1BU273owLwUwsc7RMGMO2afaJJOmc3FGuscGQFhNBGuLkAuP+C2bWAc2ZkL5
         88Nc0z6+c9LaQex9gcuRjqhSZjM5AhHs4kjD8n/bgt1o2TZiJsfW8Pt7GUsoNZllG+Ra
         mBsHquWwDB+McFOafvYdSDftXi2rktZ+9jDK/yBXtRD5CCtzEbNJ9qIP6evuCnVCwJpP
         +jPdLo/LZs4lSiKUeb8Dwk7Yg1rRShdajywBua8B8m0YI0Cm7drmqniXRe11v+TBY0YX
         3xLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798362562; x=1798967362;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        b=ztweEjSTa6aLo1VhmyiMOlc8LQrR15ySW29zz4OJM0CP748bxocwRWscPziXZrFmbT
         ttxv3edn3q1izaXYIndl7jojE3S7NZ6M1um65g3jx5yyLCn85kNYQD9ITxCBjdOVOUVO
         pQJbVEBaNqt4Jlk2xmeUf16+rKFOeC++iHbbL9QY5NXtLnD+vbfU16NJxgcItj8Kkul4
         DmRZg0LV+xAuAK7cYv1UvY6gFC5XxHcmTdHyaREHcte/R4GtK8olvKKYjmmXoeglp7Xd
         1+k4DPZFYPC76wPm/zcdUIVxpoSz9y3wZaTaCqfrICrUUe9DqnbzfzeLDBMkItmTozET
         pmuw==
X-Forwarded-Encrypted: i=1; AL+hErH1HZ8je+OaNEbkBmL8ISN3LhqDCRYHuLuV+XupsLcxaK7rSAyT2tLtzd3YHg2KrHfWatu6PJ9G528=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJulMKrBH1cxUHKhCEVp0+ZyVpbeKjCmWVSmCdfSZRhVDBW57n
	sFcOAtyK0E9VNz03ItYUyEH6/6ynAE6QqllRAx9V5SMHKtQLYbodjrLu9Jrasa42naJuDFjCImJ
	dEw1WggJ9d/Mv1dOtxHPs5D80tai+F4Q=
X-Gm-Gg: AZFdTZdsD/ujpKqQVFoDEMidzKnVJwkRBSnCGTtpIhfG2XVKeTIJrNljA+z1hkjhA5+
	ywNbpgWBQ92pmOjftmmEIqKXFecUzo7ZjAxJC8dOOBWzmD83bV6zas8AIZTq4nX6/3YmD7zpvHG
	ANDylD9d4xGMY2rXjef+jQBOcuGIh8h9vmNHQRU6mua4R3SZn3lJUruOUhMfI65DouYYhsN4KYx
	ZAHQX87uzyjg2atjjrTh7d4cZ0nuXoW4fOtr5ZZSeei7NOrkplmPj/sYOa8a5DMhVZYby5zZfse
	pBJWi1sObllqHwVX3Kd2sonocLZz2CxneAZb7cp3TsClEuotyz3NnQD5zhRuWVxHzAwm4McY7UU
	mj8fn5DEE6f3dxIqYKSYs8gHcEcDVQr+zIkQbHsn9QOex6QLzUbXUHq6qBPkNo2mx+Pr+yB1PxN
	5ekl1P+IfbQXU=
X-Received: by 2002:a05:6808:1902:b0:4d6:90d3:e189 with SMTP id
 5614622812f47-5899d3b462fmr14028965b6e.50.1798362562517; Sun, 27 Dec 2026
 01:09:22 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk> <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
In-Reply-To: <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 27 Dec 2026 10:09:11 +0100
X-Gm-Features: Aa3M54qlOTEWeKg8lZ62acfimGyvxajMQPrwfi8oTFm4cZ17rNrlo8BUJMApBbQ
Message-ID: <CAJ9Dr-ROp9Dpy44==wvMUgaAOkBRSthNWpr7Q8UuHCNpFAP-Ow@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: mathias.nyman@intel.com
Cc: gregkh@linuxfoundation.org, ben@decadent.org.uk, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

one new data point, which partly corrects my report: the machine has
now hung on reboot with xhci-pci built as a module too.

It was running Ubuntu 6.8.0-147 (CONFIG_USB_XHCI_PCI=m), the kernel I
had described as good. On the scheduled weekly reboot this morning
(Dec 27) the journal ends with "Journal stopped" as in the other
cases, and the machine did not come back until an external watchdog
cut the power 30 minutes later. Nothing was logged after that point,
so I cannot prove that it is the same hang, but the symptom looks
identical.

For comparison, between Dec 17 and Dec 20 the same kernel completed 27
reboots out of 27, each within about 35 seconds. The visible
difference is the uptime: about 161 hours this time, at most 31 hours
in all the successful cases. Some user space packages (glibc among
them) had also been upgraded half an hour before the reboot. I have
not verified whether either of these matters.

So with xhci-pci built-in the hang happens on every reboot, while with
xhci-pci as a module it is rare but apparently still possible. This
suggests that 25f51b76f90f exposes an older problem rather than
introducing it, which is in line with Ben's comment.

Mathias, I can still test a debug patch or boot parameters on this
machine. If there is a way to get more information out of the last
phase of the shutdown, I am happy to try that as well.

Thanks,
Giovanni Aduso
