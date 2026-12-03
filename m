Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289705;
	b=sLViifK/zaYi20fbLl5MSlwF4AizmaN5CxlLUMmoyJcc5Zj17d+ZeNm/qbik1zl0Slry
	 qZlhjCkMUm8rmRoYFkE69EBOC9ipsrVdDl+aOM3fUIjMCJEGiepvnvT/jAZ4JK+YrEoIX
	 aMBlr2O6WmSnGsR+WsscbE8OLONudruKUm+yTYodxA0Dm3BrstL2nkEgaFkSmvk/OgHLW
	 ntEzZF1qLGkJ9M3XV6wa7EwWaJY8Z4/AESUXe++ygS674HvAn5l8bPaSlaBZp3jV7hzid
	 Dtpq4ned2s03WkBsvL5hidOYGNwJlK4F8LSsg1GokTvgPXOP7tnt9ZZwlc0ahZsCBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gpoMFlkj6uEKKUTpX3+N5BoQEpNdvRrQNHXknd6Hus=;
	b=zUO3ukrKrsBk1+3Y8Ey6uUBaWUCAKUSSszN1TGMBzxgtV3V6ezmyHLbg9kMUDp7KpBbd
	 WhXn6/XvxE8MPKXIhOS1eMYe7D3WOFTOgSAPCDXCYfXkj78QjrFZ4HBLht8TCwpLk9ibr
	 wQ5sCw3jCtEDj9Uhy5r0Q+ASU8t0jyUDiy/ycyOGYqvZng+KlpGLo+SfYVYG+y4yw9zpP
	 R88F4wqlF49jtAM7gvNl02zantmPYLM1LtwMCgXYb/3swPay+DPV03Eag8rpJ6tZQtrKC
	 c819yrD/v51ambgujeIh9JMZbCrJqalm5LBUQGlQujElTDWAezrKuM18WuTMXzyPmbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mE3NCOP+;
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113CC606A32F
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 09:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mE3NCOP+
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbaf1ae076so19959835e9.0
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 01:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289703; x=1796894503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gpoMFlkj6uEKKUTpX3+N5BoQEpNdvRrQNHXknd6Hus=;
        b=mE3NCOP+Fyw5dPIONseCM2C/sa68Huh6PToNR9kBeVVKwj0GvjBUtwS7SbOsXropiG
         ZYeVy0WGEgkJ2bPhqrNlPwUtOsJ2qquvqVnnhvt+QoalYUb0j52dZtxPw+dJk8ABxOmY
         UKwjuv0zHHV5jVdfjE8JXF8akSlh12erWXhG4Tv+aPhZQNZy/f9i5COGVe/9l5TY+z0N
         u7oNRXAGP2S/Af7bCVSIgsUpDbtmq+fGQkIWVs6u5STwXGK51DVZBczv9w18kpyxtXpG
         pIlY2t4dQJP765/zqipV/SXHhUnQg3op/SUpr0ClXNB4rly8KC5F7+CCsl0qeLOCAAPQ
         C3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289703; x=1796894503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gpoMFlkj6uEKKUTpX3+N5BoQEpNdvRrQNHXknd6Hus=;
        b=KiYhdG4NfQp7GYrPbxWcBf46udA89GEQ4PYZhokld0PMqpwldlQFJ0+jHYQI9RYPwE
         Wu0/N9nePye+FjhpMyB+CwnzkqEEenvl95Qlnv+elVjr2BiyWqAWgq+dmekWtXrrdvpP
         x+LM0hBLRfgm/z4KhNQztATi2z+dP+FjwDgMvJME324KcfX6eClvV7mN+FSyYeXepBql
         Ll9q80XNEZWc1h3vJlJt5heNrE+QZuvjjzx9O7NrvJVk8ALtrVqiQh8OZAarjrGo0s3r
         hPKbDd5JCN34aq59QhMp3hpdqz9K//R9t0ADJQFCyErPa4qmiU0QyqFpgdFtbmdwGyU+
         8AuQ==
X-Forwarded-Encrypted: i=1; AL+hErHyMyPph8QsT79WGyLNe7+pB2g9sLWPgs7B2CRWumwayOxzO3s3MR2PruLaAUs7CdZWadbjhqksmkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4ZrePi8kwJJvoOaAB/iX6szawLTk9mrk1iCh+arcIHFTq/RYr
	F1pMx3ge8RxPjCNukYPU/ls0MiSEaI+ArWTQA4YFSdh2nkL3ea905+69
X-Gm-Gg: AZFdTZcMsWjKqUE+42xUFNmHHq7LDOraxXnsKWlRHWyCFF9xm+84x3U5MMVt5VdyX1y
	bvcMPoO039jtYDMSUekEDmHgSgyWV2Qu3fex7j0bP0nAheF6mAV8Y/hAMe3/W1cXU2ITOtmqXxX
	9w6coQU+LmyszaRxEXcH7BJyettWYNOEIRGxPQayCITd6r6yzdslZdCHUhzKsuA1EusXQptZaDv
	FofkmCdD58DMFiC72lBRFbaBlRuTqhLs8n355IjvSS+HjJ+APV3YlTcw1mPWhz6o0SY9EmnjI1M
	m7ADaCijtFsIrHkARGV1TQ5hFWZdFeph+JN36zHcOzZX5sh3z2+GFkS2JakxNsrPkrNXhMS+DIn
	O/HE2o0GVsmYQlXovhngsAHvQtCRWC9+Zs/Qe6TjMKyniDO8S/Bn7bXLWHj8qEZCJWrpfAfZRVV
	Iu8iChjFVWFB53d4BYeCMj/rSVPXqVhRuBJfA7pNQ090fs0vjZWxH66ld/2wfvBhxBOP46Hdc9B
	sMVbG0eIKOxWYsH6mL7hQCZEGqJgso1qGOhyvf1A5G9m3uTbK0/2z6e95eCUfKeHLMfxsBlf4of
	kmd27Ncv5B6OkL2yMqfo2AlyiTH2fmg=
X-Received: by 2002:a05:600c:a0b:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bb8882432bmr835442275e9.25.1796289703222;
        Thu, 03 Dec 2026 01:21:43 -0800 (PST)
Received: from fedora41 ([2a01:e0a:1058:7c30:e315:b955:cb8b:b86b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm78657105f8f.26.2026.12.03.01.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:21:42 -0800 (PST)
From: Timo Joannin <timo.joannin@gmail.com>
To: oneukum@suse.com
Cc: bjorn@mork.no,
	gpsuarez2512@gmail.com,
	gregkh@linuxfoundation.org,
	hanguidong02@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com,
	timo.joannin@gmail.com
Subject: Re: [PATCH] usb: cdc-wdm: fix double submission of URB
Date: Thu,  3 Dec 2026 10:21:36 +0100
Message-ID: <20261203092136.247497-1-timo.joannin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
References: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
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

Hi Oliver,

Thanks for your reply.

> Are you sure we can divorce testing and setting the bit?
> It seems to me that this leaves the race open the open way
> round.

Yes I believe we can divorce testing and setting the bit
in service_outstanding_interrupt(). I verified and every
path entering service_outstanding_interrupt() holds
the desc->iuspin lock throughout the test_bit(),
desc->resp_count decrement and the set_bit() sequence.
And every other path that sets WDM_RESPONDING (wdm_int_callback()
and wdm_rxwork()) also holds desc->iuspin.

Does that seem valid to you, or did you refer to another path?

Thanks,
Timo Joannin
