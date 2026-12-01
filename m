Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156689;
	b=SsktuihO6SbX5lwA6PAkaQYUaRm/T/w0MFIQ8RTVAbgFRhpMwiSXZuGT9qH0kj2jjD+C
	 L6WoYqV/0O87OYb7OXZ3jv98nLIlRgnZhKDkp4FriXze6GhaVabs6eSC8mqBnP3ezP8HP
	 kI4sW9Cu7Syz0mkdetnoTf8xPUHNBURVvaBr0MF8cW9ZCwfDbwFmAFk5Gwwd6jXfDACRp
	 fLYF9una1pciGgdfe/VHDxdFyRlmaxoB5gnFUEOr66jlKC2Kcp/4eZx9z8zTuNJr/VT7I
	 cQWdHr31TOO5nYSqL+wri4m2XYz5jyh4TnCB7gsGrjx0e2q+akz9c/u7aotMQ6DQi3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GMP0F1bFIIG2p7ng4FjyY82DlxI3iAmVid3YfsvYCno=;
	b=sW7VOuwCaeQLKQpW+OsUHp4vsN8taep6kPbeRGsiN3WmayAi9AG4etxxuOZIyiX6v6BS
	 tKS7tliLVq3aG/aX8Rn7GJ8jFYCYxfNF+EVCvv8yJbVtlNQJDeX/fgbq7/dtBemlb7/+B
	 NlIz1ROTtJ+a2NhpsCKdKCiAZuaTyldYpZNd3ZdlTEiDzJMZpVccbegjBH6p7bpq2zO0U
	 PdCDk5PN7qHnIgySyeuWvYd0bauVtIZQthrdVeLS+KIm/OQ02xjShhwwAnFXC9Y4dwUrA
	 wmEN2U6/EKqwKByxKOdUraNxr26bqxeh4uw9ZMk0bYQTOT0svC1SSCjIRRo4mnFlssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=WRBT01fY;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4467D606A32C
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 20:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4467D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=WRBT01fY
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5786e099cso12526454c88.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 12:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796156688; x=1796761488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GMP0F1bFIIG2p7ng4FjyY82DlxI3iAmVid3YfsvYCno=;
        b=WRBT01fYeIOEWRSf5SSHqkAvs7Q4j/LWogqQyrGoJIPh/CTS1Ruvu+eiEcY5Sl6w68
         1WyqWOx1kBQaOdYZSgC1EEt90SW2TuyWIGNVx0ffds0Exnjp/ZCe2wg2FULTWQgBPruI
         Un76Tbw84gF+KiGtuUjWroCWU9l28LJShyOhbjH5v7f83kN7kJBckbb4v/FWNWU/d1e2
         Wz5+ngj+xj60EwDS4hFuTR7Pt0J18Spm+acaxhPZAWwg5ptNO6kRjaU7ELG2BHr664yd
         E1yOcuMdHwRc5w6Qqod6NhgS0cDBUqWxyObFnTtL5qL3PkOa/W/8PtL3SWwBng+/8UKG
         Lpbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156688; x=1796761488;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GMP0F1bFIIG2p7ng4FjyY82DlxI3iAmVid3YfsvYCno=;
        b=XQMKCXm60RRmhfKSTqEesXGbhSy68D2UyyFjyFITkhFAVRt8wlsCRE1oEUmDKtzA8x
         XrXqGS9z2NViWUwiOXLQVQRS4vgapt3fUjZiQupvKFONegZ2WK82vqE+EOScPFNivj0M
         n9JCyjfpwvnhwvdazzz6OemGtAesOxstE+VzV57l+foQcI1/VjgjCWl65HGF4Wy64tMl
         2a40ZDo1vZe5K6/gn+6lBzKZGlU1InzMJ7XQaSf7w3I7wt8sO39BgXMgqsktTNMKiTFR
         u7Zn8xpYW+hpTnPy7/ckrYEFMd9H2nx4Cvnf1m3SAtBPJqR5BHO2uBn/jnHGZVNUhfm/
         1N9g==
X-Gm-Message-State: APuU4Z8BkSvsAYVP0HVhCPWsIewZSdd46nnat15koQr1HhZm+vilR2zy
	J7B2w/crR7AxOHMT21WF5zftO1O4DBpRLn24r3KGoUVX59BQxS5A29a1H+7SajG7C0rBtjQX0Cy
	G33K/
X-Gm-Gg: AZFdTZcfQTdXloYyIUG0JB6a7PP+T+vpKOzPVSB3YLeLtADQY+rTHlsXbYrfBXV25sX
	+WUO5Yow168qZ3xj9LNTxQ0Ck+QUfJHeXlPW5A1wdK0/NRHYoGZ6RbMJ4HtKvvm9GjcrHbZoaO3
	QhLj0CnkGBYViu1eAqnHExEc+Bya4CmVdScqp7TWNSH76iZ7IGssV4VDA305FfwAR+CLyb8p20k
	bFI9ieHGO8nMzNKkoRx0y/xMRBA4+wrHTcdggjHKMCdAwG8iUBOQVBry8S85FhfkzfaXxlUfNtt
	fYJa8z07thS5MOQ6N26VnTK6UDQy6FQs9E8ZDPj4r7ImggcqUGJ5rKwZqFjjA0THvYzQO2Q1bJm
	OqS6UMUyP++LVm83eTUGWwV5aX/nr+BClbsrmpHlt/vPFJ4RkUuGY/sOeC120TPxtDjfPV39DpC
	7nQRzxlilWbPviPw1it776DYXP2W+eLxWY6mFfBwjvRDX8HPWPeTMR0Q+u4KS6QQPEmS2cINy4+
	ZSQXmCpFOMEDFY8usWUTCpl1/YL02aZKy8QIf6YANYdGNpBllRgZS9FngepzGXe9cCCp6MDyjn8
	hfCt75W9uwMXGW+f/gM1InW5UchOPnoIRf/VLkettpMAbtGkJy1+CZ+kCOwjeqkmvzmwpGyk2PV
	gxvcnfaoGOYems6+EeKCgZBE7
X-Received: by 2002:a05:7023:888:b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5568ee910mr38336332c88.22.1796156688337;
        Tue, 01 Dec 2026 12:24:48 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm84786483c88.15.2026.12.01.12.24.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:24:47 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: lihaofeng@kylinos.cn,
	stern@rowland.harvard.edu,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org,
	13266079573@163.com
Subject: Re: [PATCH] usb: storage: shuttle_usbat: clamp device-reported read length
Date: Tue,  1 Dec 2026 15:24:46 -0500
Message-ID: <20261201202442.32470.17876.05-usbat-length-followup@trailofbits.com>
In-Reply-To: <20260822194728.4151923-1-lihaofeng@kylinos.cn>
References: <20260822194728.4151923-1-lihaofeng@kylinos.cn>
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

On Sun, Aug 23, 2026 at 03:47:28AM +0800, Haofeng Li wrote:
> +		/* Device-controlled; clamp to the command buffer to avoid OOB DMA */
> +		if (len > scsi_bufflen(srb))
> +			len = scsi_bufflen(srb);

I rediscovered this issue independently, with AI assistance, and was
glad to see there was already a patch for it. In my opinion it would be
better to report a transport error here instead of silently reading a
part of the response:

		if (len > scsi_bufflen(srb))
			return USB_STOR_TRANSPORT_ERROR;

Combined with other bugs, this one can lead to kernel code execution,
so it would be good to get it applied. It has had no response since
August, is not in mainline (19cc08c1a6a6) or usb-next as of today, and
still applies to usb-next with an offset.

The patch could carry:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
