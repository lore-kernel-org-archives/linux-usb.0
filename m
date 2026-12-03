Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296071;
	b=m3ur0+3+uh/kdiYVy4ubWPaf1PRfvO9JXQjkAx8ZrkBdMJkW7CJ21yXOEjP4cjOKKmo8
	 si7aAkiQFvLZT6jjCwBQ4GHMyM3ZFup8JlFUVNwAgQewfLwUSE02jlgxY7Yl4AI48y0w5
	 7gF8LC0BDxicSQtFOcezTvTQBfDq05R70fOI131wC7CkyC2rokRQ44rHHdtPSjqlGHfrD
	 sTv9E+fo8EbhpEsJ5YEmJGR8zs2Vk3MmLaspYqTvc2uUnDengy0dfAEn04a2wQVJ9CU8U
	 573oJQCPVzr2yfkP/PnbFBseXSj/eEZdb0Tb0d4CvBWLKDGAF4ZCRAP0PKC7ZLvqOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
	b=kSEisGDIzLgxbGfVlFq3bIiy00YOAMZHeLim3LIhQdYB1beGr9U0DtcYjikuzuLI1jQF
	 iRPo5eNod6kMZ0NGYOlVqKsBaKRTB6qlDAY/lYLrBOTiVyfkEiVnjEYNwBxn5rbd9R6dW
	 48dTDMwu6dcKxe6hxoaaBok39uuI7wNNzjgR75OCLMAxwWwOcuLK95loXZRc3t95/SdBL
	 2tB7KmGyqpcUhEjdDe7jfPzBfCsuE8prxL2T0mG10YfRVQmDEXmBUNJzSwhiz1PsYmj8C
	 qXZe2LHtyw3d04Zmi0CkvkCVhiAdAKc8PYODn5YQ6uIcVwoEXA5XG+3JZsP3sM6RPWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/+4wOXP";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C65606A69E
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 11:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C65606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/+4wOXP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso425553f8f.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 03:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296070; x=1796900870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
        b=C/+4wOXPfZmw0GQQQCWml9aePv06mncR7W3gqrOuIgr9aFcC6kDtbP5julEGG0J68Z
         g48PUzmHGZJfAA5Y5/DbAgUXQ2m+pgKtj6tup/pArgiuKkZy29C7X0yvBt2P3fh4D7bt
         lq90PSdt01k8LPzbqNqeN5Qn12N+bCSvXwZ3qVD56zRhR3waHSi5TUtj7yyAeUJlvBfz
         f46jqQbHC2ySjslGCYQRG7QR0pg1yKP2sy4EnlEK1oM8yzFDIndVZ7Wzwlrkb16mDFrF
         N0FCdFFJkIgc2zu5XjPWxEE3g2NvHT6f6KnjICfbyO25sRHsBTB8iRQIQd3v915yMZy2
         VvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296070; x=1796900870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
        b=XzM0RYsX7EoPlNpNrRq2eazDISkgLdLE1H5pU0D9muKspSmvHgho+EQqG9kYRFy8wF
         Fv2SB4V3HhEqbokeYn2Gm1+n3siuTTrtKmKWNtl9Wi3NFcZpdyq2ayp9luYrhbvD6J3t
         SdAE4isPtFtMAGC1euKAS9OGTNv7GXHKWV9DDpF8IcAuhFpfsgi2Fqq0/kNv2CuzUKho
         QgnfRcrbSJnB0IgDu/kgfd63BXzr1TncTkiL7ohpjtjIfHOj92v7e7XEiw7zXDlvOoUK
         K1R5akxy9kqH1Ag29J2XP0toOpGBAJeYFzbaTVm641X5/rLVH1iZEEjE9YhHgmH2duRY
         GZJA==
X-Forwarded-Encrypted: i=1; AL+hErEHJg/Nc2Jdn4oD8kilocROVdgqNP19UvhPX6cyRzRDitbTln+CgtMKxFVFYanu1HmFjA+QD4GbRZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DeTRO51VoXNfbGLu8ray4FEecYLbOSwHG638a2ShnYF2yb5xj
	zlgpIaAuvFxnJ+ggsSCC9X/NWicLTyfjEfcfimTPulPv9yb72cIhHfFE
X-Gm-Gg: AZFdTZfSOXTVOpgVUlmmfQZuSPwpD9oYHPazqRCfm3UEB8bKxZD2pgGZlRtr0hvlGAs
	Praxs6s+VvFmsupd6IfhOs5CwvkdvmQiH/9nDCil4nQ+ZvsHM17eEbmaM+SQNcHMwBDD/H3qyt5
	sqTWD4NoyGtn/P9nOQ006824KKMZN/+GsG5Kg9DgKjpt/OvKPTTiE9mHrjm+coWcnyV90Onylwj
	mRIxTriL6qGeX2F8UCLrRcSDrtRZ3xMV/+yqAc37zihfIG68o3Bm8Y3+jj70mhe/iNxGw5UwGeA
	ZT1emPj/5YM4ROypoZaxFQWHnrFxcxC1Ce6kXDW/8zaV+wLNSJik0p/A47WApa4bZPfHzwZXr9l
	gH1gWZoCbZTZs0o/JcqAe0mLkSSLe5WqMNR7fat4yEi78AMLpy8bg2YA1K5RnRN41os3w/IT+Dz
	qFBfUElZWcNZ7QQZ5WPumo0DTjxtIVE9n+IUYf3YCv1ot4ivzs5eS5KqWlNXy12kyxcgKgAa5cj
	wDboXGj/TyE8WpgRJrfdk8yNo8pXmfNkk/prdFMphyKC/lgwwIXALJqoZTw/qDAQOeBN58GmCSJ
	zSnPtb3hQjsR8SqNZpmW8dq1mi3y
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id ffacd0b85a97d-4abb86e5099mr80974478f8f.57.1796296069522;
        Thu, 03 Dec 2026 03:07:49 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm83465790f8f.10.2026.12.03.03.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:07:48 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	oneukum@suse.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahdi Yari <m.yary16@gmail.com>
Subject: Re: [PATCH net] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Thu,  3 Dec 2026 14:37:40 +0330
Message-ID: <20261203110740.33917-1-m.yary16@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179627810686.3146.17258058159289526658@kernel.org>
References: <179627810686.3146.17258058159289526658@kernel.org>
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

> - [Medium] On weakly ordered CPUs this fix can still lose an rx-mode
>   update, because only the reader side of the bit handoff has a barrier.

Agreed. The set_bit() in usbnet_defer_kevent() is unordered, so on
arm64 or POWER a kevent that is already running can see the bit before
the mc list change, clear it and send the old filter, and the requeued
kevent then skips. x86 can't hit this, which is why my tests didn't.

v2 will add smp_mb__before_atomic() in usbnet_set_rx_mode() to pair with
the test_and_clear_bit(). I'm putting it there rather than in
usbnet_defer_kevent() so the other events are unchanged. herd7 with the
LKMM allows the lost update without the barrier and forbids it with it.

pw-bot: cr
