Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834360;
	b=kU9UjCQ+vgHCgMGZXp/eBAkq5C5RaK/JzAuj2QXC4QwIF3J2BnCnZzV0iKr/LlKG7Bui
	 LPBPjiJBVZi7aX4HNSAVOcNBs4cWF1hQ5PdiJ598PCf0gCXPSZWSGSZPTnOarPvFzbbYL
	 ViNHHZeOmI2vtxEV+wtJbjIeC3vQsuLJtw6Iv36PjcqGb/32m8fgI/Wrxp0g73GUp/Kbv
	 RiEJ6i4k6kY6xBrmE46vrX09/AbG34NRZrld0ZqSHHAv2yw7lm2XGSPcSFj9P94QXHPst
	 LHaTQqueVM/mdNvRQgJ2Z/ZSBAfujGyJwZluy7y80GY3r7NUhWpMsR77eTo6g/spSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0pLJ6BgDAByvQhb/fr+L3Execbh8ate5OMeHdJsR//8=;
	b=uFxGETzfP73GxbH//CzmiBpoU1a/kaRYnjbJ0Ht5ilTkO7uqv92RmPC8W99ii0TZ6iCC
	 ZAoUZgajSXPM+uqWTYYDxHwaz1i9Dein5NKplhC9uYeL6hmaKQ52/UKN88f65bo0bOZQn
	 oKwdCuJ5go70ma3MAN1c2pmLgzqActKYtGlI89baK+r79mQMd3BZbexp9aqMAo6BAFAlP
	 3/nBM/EdtiIm6gxY9GzYEfihR7IZtAiPnm3MMM8cVyRaifIApmzeyfg9v2I12vdudsziR
	 RNMvmxdxWW5rYxQm2thzRcOCdcQjc8/KDAQ+hBLCpGSEBpMATBdiWv4R0Fymg3PEUpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=alv3+xid;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE607606A683
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 20:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE607606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=alv3+xid
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5624ef6e300so36921031cf.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 12:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798834358; x=1799439158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0pLJ6BgDAByvQhb/fr+L3Execbh8ate5OMeHdJsR//8=;
        b=alv3+xidZawszN2gqjJw7KZP8fSl8p6IgdYNoJb5/aY7xvfeeBV8S4xRw9oDzxT01z
         bnomacjyC1E9Q0jGVTurh1xeqMlqwoL3jiyoWm6y39bUVciGtU9tIpmOoff6CI/N0uMU
         l17Koupq47m5n8vgi2OhZ6zgrTSjyCCQ3TYJOuJatO1NbTu+ZFN8FFGZgrj6DVZglDSK
         dZ8gfAQgj4MTCNuHzYAkb5JLl5OzfUvqldxsnvxhzKkPAHlU8+aLCIw6nwk9xCsLPb0O
         mBP/eFj5SoHTxFL0ijjB33Qh8oDTYcNwctp/iPVP41lUspEnfyMX5TRHim+OEahWrv4P
         f8Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798834358; x=1799439158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pLJ6BgDAByvQhb/fr+L3Execbh8ate5OMeHdJsR//8=;
        b=ySZSgYbsUE+RLxJv7oCcq5KE8jWie1XgghPpziy5/0reslRTqGhm5WmhyBf6ZWpiQT
         d4mu4RgQmUsLLshU5w7yhpV7YzaoYrd3ptu/nvzT20kPRkHZboEincg1HUEefU9jySRk
         uEbkBqJcTl31yLyqjkgOYAXZrYYNKxqZJHt6Ib8bas5ibXi/sRrN6q/PI4fICB+gY2Mi
         uiVKE16JZO5Gw/p+MEHYNhGGXFGW7qnjwrZA5NZhXDHa6pO6Z+h/vjIy0EcEXP9SjljD
         Ufa4vex1CjOJrJ+vuolNpn64cvJFnsaAGINXdY1Z8MqMNFFTxuBrYLrbl7TtLDWmIeBW
         pGrg==
X-Gm-Message-State: AB4q+uH+tBLimmiwtadBtASojABc9puGM/0nBeIAoYkMmtmJITiKXErJ
	pZS41JePwMEYwItGuX6mJMrzldlTBlQLQwEiHEgvBT62DHSc7JNWENZYrNQpgssRMPs=
X-Gm-Gg: AZFdTZc+EqFLUbEnCGc8nEQW07F5xmhIBC37HJOqNyE1DFPKw2OmifLw98MeN5mqhnH
	jN2ToSUZcrXknHYNNj7wDM2PPRhQrua2VPRGGWorY2ZcedHOc2I9gsLN8D3Z5r1Pn0hrJWSeTvq
	w5NvpRVKoUqlmcn2ClOqTr2cddCrAz5ouFeBobxtU/wESH13zqZQJpu/dxMpES968y2IxYgaJ+W
	iLNcpbQEyUfrLugJK1qtnlyk1cQ1CRwGeIc9jEccH8IPCVIP2rTprvk7OLBaoEgsXrylBVa2XPO
	4wRIxndz/lAOCRMUCaKWcUf9tMNVa5S3oYHrswRakZSksy2ISkNmZu2/YUQjnhPGABYpVTeC3Eq
	AE7tA2RD866z9V6aWhemfQWpIiakKWMEZVfURPIC/p/buv1LtS7lClOfE4yr2vHHMXh00slAjJc
	v+py7BLM/M6FKBZv84ihS4GdlSZznJF1qt+Pde6RkVYXh+1IEy5gz1EEjZvPmCNZ4RMfqltbFGC
	qFYcuVYt5IvW67Zq7ioE31LCsTWKbeVCZIN1qz5UDY6Zzxd0yFpEU9wjFQIRY1DJk8pf/fy5bwE
	JTz8iOQE5EOhW6w68/xg7mvTdsvYWwis2LJvANWzMjqL4z2LeocqANr6LKEa57yrXwCLx9OOX+n
	vUXb/fNm5mDcx1RTycVbF
X-Received: by 2002:ac8:5f08:0:b0:562:2a5a:f943 with SMTP id d75a77b69052e-5622a5afca0mr339520161cf.28.1798834358684;
        Fri, 01 Jan 2027 12:12:38 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-927fc48d868sm6202366d6.7.2027.01.01.12.12.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:12:38 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: composite: skip functions without speed descriptors
Date: Fri,  1 Jan 2027 15:12:37 -0500
Message-ID: <20270101201237.4489-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101160625.44487-1-bugs@stellman-greene.com>
References: <20270101160625.44487-1-bugs@stellman-greene.com>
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

Please don't apply this version.

Sashiko's first point looks right to me from reading the code:
set_config() accepts a configuration that doesn't support the current
speed, and this patch lets it become active. I'll send a v2 after I've
tested all three points.

Andrew
