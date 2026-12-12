Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085171;
	b=dXAhAQvbLdbZPzDQqWnOC2kPgdCGiuuX4cTh34dzbvu7b2Z/Ook4K/xv+qG2xScwvhar
	 8XBxLhjIX2DH/2zX2w71SOR1aU/xZPFPX3a9Hp1U/glgnVc7jM+63FHuZYU4Am50PIyo2
	 NRktHahoAlyAqCIxRNkac6tcoYJ0MJ5EcBCwV4A+OAr7oGBS/+peEgmXoVq2MhJtecYIJ
	 UVHoFmsKC+RnIsRE71NpigfoSNXgxkPglHhCsDEe1iTkrUrlK25mgdVMtvUWLNjbzatQ2
	 n7ZXK1FHybD/DBT4KCTDaQ76YXyGj0uWCGLz2wBOEJY7XIgIO4qdFeX1ibqrdh5cqTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
	b=N/g3kVQ+KGP87AoCrBefS191qF2epvOVC95jFqQbRv4Nad687g6IFH98+zyPuwqJ8V+l
	 6QZ8UvGN3YTuHDryTWh28Qr4JU1A9fxWbqsEhc5Kie9cOOIY3P4XCJPcRvCCNDja8Ah7+
	 Tjxujcud7Tvm25LalLQ+Gkl6RPYMqQyXMsRD995CGGOSuNdLKtr8z9AAiHx59WegEKxzk
	 VIF0yfxM+WavTCNeHSmGPAohiG11CzO1XxPSV0SrpYChqndqzTD/Dm8sb17VjqpJfUc3n
	 e7EJEwemvhKG6hCTLs0+QPIPw+E1uIDwcFvYYwtmZB8oipeGq0lCfNR+1eTpEi3Y77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke0sSA0W;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F235606A329
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 14:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F235606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke0sSA0W
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so14880795e9.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 06:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797085169; x=1797689969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=ke0sSA0W/uTjjoG2s7KVORtL3Q/y3MD+Iivj7V59RCEwTy0pXqx0X8637hn0BQxv4B
         Euyg+7wepO0fur414XyaJw/aWADsDq+mDYErML1UG/X847adFwTzFUm0qfNHtTSQK4+W
         wpnrduuTM2st08Z0XHOD/UbkT2HCH81DTEO/xXPlEI2dCRrMvEXtYYsXpmxlYHT4azem
         g28VREI4WmZ7p14oiQVcEuFgjZW/FhYUjEyfXG3UAmpmoIWPK+dIuOa6SR7ErJKw2zgw
         6NbqXP440nLRESnr8DcFg72Ul5jVvtXjozzNUij2k5q/JqsNrV817wSrcxT6LJjokvnE
         AYLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085169; x=1797689969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=v2nEyzSpKaYPwqHdjVa41Cz6l6+vbqqpU9j9+TncloVAN6N+g1OWpa8O/3BgFH/rIg
         WF1/oxrtXNV0foetOd58fw2z4lsKxbvkRHJD5bUDQlW2/7MIdeoQ34Qug1LW2yJ6DKz8
         mWNixp2bPBfx+pzNhbuUkpTg4i27Z4u+iDe/f/DB5EMVBIMbeFRKILuzCWc5g50/5/rp
         6mhB5iepJibnsyWHYQEJO9qfvdx/0/+XAh97s9Lp4RBJhaoR6n9CI/T3RcnaX1gHN6aZ
         2bye8en9eifCpu3z6kmZs4eqytamWlWMjYPqeq758GV4BOVgbJcPayFjVudBQeIFxDQm
         uGJw==
X-Forwarded-Encrypted: i=1; AL+hErH6x6H8o94O0DhvSK6k833j7kduVcagVez7VPf1Tzid2GP5XDqiGVTKiXQ6PwP1CdpuJVigmhlDNYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tVImYfXWX208A+Vv7qmyCEVmbbItugJYjpO5y/LT2yL6xvywb
	ND/yyjoNUtwoOyLcLqBTz07zOLCJyAjFb5XzeJtcsI3rtxn6kf2KkkHB
X-Gm-Gg: AZFdTZeEIFM49r4fyMvHpPSiJ4/HMlrSKOZ4HCHW/L32ttc/XkYCodCouVrTjLiE8BQ
	RIPMAaV5ctwtzD+uwExqE0Lwbctt6dCUwsIkn4I/c1sJvmCD+LH9rhkvre4TUlh22hSMF94MJPm
	opvfkPuHXiFUH/lIUrcH/yiiW5/8BJYk2hxqynbLgdX24tk5AV8BZDDUfMUvkLcep0MBg9dvR4q
	FlR7CU4bxaY333VA3AB7JPR5LvHcjprYyJSZ9kVV56YdlDAAwg/3oqnt+pOAOP3tMD5JPDogXjD
	CyJ60up/D8oya0DLJ4ONxdSYV/d0SjIlIHlXgBR3xFDECv43AvyGAlFwFsogZI3YW6//4K4KZh9
	F+JeJN9G6PY1TSZbFAWG8LTJL36/qdJuZRpe/+FDR3wJWbfhiT9mVMuNJ+zFCzP0/vhuULi3amZ
	ip0z9Pqjx0mBMTHIeVGUxFclogP7tmQ9j+VZ16YVz4pE7CkiK619v3IxHaWPnZO9r3uvfH4L1nm
	D4vwnC5mLB1dD3RGSvJYCglMaMY+PAuFHdeG7tSiT2iIBL80eIP7TxLO8r5fJwKENKzUChffLoK
	t1xVJKcWK0ebiGU7s9YUevitDNeAVgA9g9gv8mmtvlV5PXgyWbfotl06nJCq
X-Received: by 2002:a05:600c:414c:b0:4bc:3399:c9bb with SMTP id 5b1f17b1804b1-4bc368765fdmr17340875e9.14.1797085168855;
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aeaa8fsm58046005e9.2.2026.12.12.06.19.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Message-ID: <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
Date: Sat, 12 Dec 2026 19:19:24 +0500
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: saadahmedcronos@gmail.com
Cc: dennis@dsine.de, gregkh@linuxfoundation.org,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Adding linux-usb, the regressions list, and Michal Pecio, who I
missed on the original report. The full report is here:

https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/

#regzbot introduced: v7.3.7..v7.3.8
#regzbot title: xhci: GameSir/Zikway 2.4G dongle falls back to HID mode (-19) since 6895dbdc19d9

