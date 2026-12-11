Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998384;
	b=wAWy6re+3cKT4RzB3sDk95BUMNV7GJYpqkqE2Gt/qjLGs1J9+nRjb6h3lRQ5oD9EPMfe
	 i4kVld7oSI2G8bSspoCiXB/yVfRyR0lZAvKDEH3M7OnYQO9lNoL/QrTt3C0mfBYHHmCeK
	 4VN6BbyVnk6H5fqx3xXT1LX0cDbHPAcnIApGKLqyZvRf8kxnLyur7tDpl+WJNYpkD1Y5k
	 CuF81LjxPzDX2+g+VbRt7DP1hNSX8hiqpWYG2jnem4bxtSvXhelK8jc5NYwcWfSIi/PdO
	 7+IUe3LS1QObdIRmhkd03FozmwIU2LCEAPvaNEH3MpFp3y7JD2W6KROh4dgF9s5kSLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
	b=m0TkcjN9TRgpuLXe71ugLdi4rlcTe3e1m0MTdv2Kg+95D8M4wzEtP/LUIi2fOnk0vlkP
	 6TIBUMQ8Id6Nrmaz/cDWpplIA740VgLT+vFvilJYasSz6v0FdFMcAVDICr4+zVUF1E187
	 DRQZKnvwndmV2FoNvPF1meUQW3TqzMj8HUK4RWAkZci2BzK1no6ETnh6tlqnCcDA6qr88
	 /sSGImwHWql0aTRUdQWxIGvh8D90mPrzsPekV2q0P7h25sAKFK1JRM4xt80JdndmYSqbm
	 KmzX0ERBl1+SnHymMTS8pgc6GNZoChMOP7MyLKbjZh2eFgcUDxSnujUn63eVUrIvXbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUx7lbsF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF0E606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF0E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUx7lbsF
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso282380b6e.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 06:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998383; cv=none;
        d=google.com; s=arc-20260327;
        b=UWz6nF1XHjJm9A0wFJDRZNmUyIWCLmoasKiia5tRwhwDLTa8DHyu0Q134UVIWMKb0R
         gXOc3BuaTm9JQMAYAwhLbGVOfgX6hgIl1UYjnK00DDT0qisMf3YDRU6k60BfUi52TAGh
         5yw5va6Sa06diUjGdtA3f/fgDbDVQ39JjCGSkWka2C4o+YV8685jMwRGTpUV4j62IpdE
         rJdjYsAijicf+QSiF96ZCsjFWjGgfbg7ziUAb6IyooIJDTNZVhQv0/2W3ZWNGDUbFRIa
         mr32MEwlScNQknTS8uZMzNm20Ub1vu9cTE+rhUoGw2JC+jIcE3L5q5PSsWt2k9xF2olx
         hWsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
        fh=qXBLxro2L5c1dxiH0zZ5Y4s73zyKtdGxrl/ReBO/K5c=;
        b=gyCn5Pq6cgh8MgSoZ/eKNVkgxoiZvVPUFsXw5vY54R6YUXWomZCbuKANUOO6nqiyWi
         6QY1NyaEQP6XUYu3ByLsIEH7TzcEaygC7sWLBmCvsfQy24EzIK0Wzd1B51PjeF4fsbWc
         L8DOfl8Gx0jCsJCGs51aCJHM2tgOjNreS8Ktamk2tmQTahRtTjEzqRyLguEcOhYwDmzn
         HAc3UDMd/Of6E/Og8yAg3o1c9IF/SPdNmitISpCLbMomE4NU7sgNiEVxFXjvX0csUTAb
         249sJxcWusgKSIeQ8dWGR0mVqTqiIYhAnAIzkb0cwnjdk7iR0N93iKuwOlrAbn4t7Q5+
         xO3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998383; x=1797603183; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
        b=yUx7lbsFCKy2J3pJ7ak9+p7R4+kxgsH0k3WQBOuU4uhDlRUFbJicZ9qYCM5kPEC1zN
         lh4pDBw9md9BgYX4b44601uP22YniFPbKTX9BcebvJpiiQjmytIS45jH3Rl4rd0SM0sf
         38AfzABt3M3miN7DYX4MFJuKJxZCwT9Eq5xR/zmFSbeBHoEmCk5h2FdB75WBipS4rotL
         sEgjqoLVE6LOrg38SP7bDQeQrY6b6OioO2R3/nY/cFT/TWtGwg01zKyRkM+H5TkHzMpR
         SgAxijKR8pGX5YWXB/OO1TED2cdROc4MrRuVIbd0LJptQUlNDq6nWuXNN13+01s7exsy
         VrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998383; x=1797603183;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dpnXkW75BpVZilMQs7IJhgu3zNAra/mmDbd+kulBpMY=;
        b=aKDaLytYZNDzSUBGhbu8gwsabd5ISYOP58OaUs+qX25aQwA7qGoEQjjkgjSFQcCSA+
         nIyzFZmjA8PTplqNv58HL6WrYkr8BNeorcfZZLV6t4bx6cyO7C07UlMaOHqItEqKn1R2
         MBkaytxlpcsbKhjBB/PUOWLmXs5Inb2zh7ZdB9p4GNBYh+Amul0kB/JJYFqPu2IECjZz
         n3mcMMHPk22C10cQQ47akEtBoLK8OlRT1r48nWf3z/heeGpZ05UrzkYcU7AEVRDw8oqu
         bE5yPRw/BM/2W4IWQySBbrHOv10kuCF7nypxNQPCuG3iAMw4BED9UHrt9sTlNpo7yGwZ
         DTaQ==
X-Forwarded-Encrypted: i=1; AL+hErG+D3PulkeB+8myWVvpXTxaR7IFXFJ7Oq7wGbglOa8TBFFZqWoNkpvzZ3rwkC88sRCUeP8YsUHWEfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/g1nH/wR/M7xbmlWy2Zj3o0t/R5Tp6c5c5vXYeCbfoXxkmzsB
	z/xJtsxS76eZOA5MODy1ezqt4x+gC5i7Aa54tw2USMfrJb4UJEg480nw9NbdMaBauKAofkjmFxD
	UmAEVPXSayRtO41yG6Tz6VoBW2d0/Wck=
X-Gm-Gg: AZFdTZfPlslYyH+Rnyx5tQsJNc1D3SaFELMPZ97D9HPJVRE43yiTl6c1OBzwOQhOObx
	WSfwDeMXFwi26+ikyy6UMwMZcWsSpsYfOcPTAxYdMQdL1u587ESNckUQwVc/GdQ3C445gE6vbgo
	LoyY25lWYh4fqDr3L+/bNNbFVXjx8q4NeCC1pN7SL4YQj3IKi5SC3NT/v7cNm3okLS0oQWv4EPd
	4YPWLpYUjB1euf622rhHens05yNANbNxblKHOn+FYJ0FyT15Edn8ggNra/9pN8MrXFLgE46U+JD
	5NSksxIzBTo/GaFFxz89O4Xa6anThGyHT2zBrXv1cp31uLuR675Pu1aToPRoJAH9Y7571W5XIIb
	//FVbZ84cJYPrQAb5v62r09pur1sMjkH/J88bUxbE8NGoivOdaEUQTcfXddZHh2aAqk8+zR02xd
	wjWMv9A1sgjM/SI2URQR9IoHpFS68bgonv8r/n+KJQRkzp8ZtO6lf4
X-Received: by 2002:a05:6808:c136:b0:572:f1d1:d6c3 with SMTP id
 5614622812f47-57fc62a015emr3019252b6e.41.1796998382730; Fri, 11 Dec 2026
 06:13:02 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 06:12:48 -0800
X-Gm-Features: Aa3M54q6TI1RLmU6Nkvw9sP27wfRGVCuEQfhyGQ1xKRO5Xu-VJSjRfkMwwBg5eE
Message-ID: <CAGEkeHf4vACSvKFeMp5eS+Jj1hz_FxMfYqtvd94TcYQ=DphodA@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] usb: gadget: f_uac1: fix feature unit and AC
 header descriptor leak
To: vineet789thakran@gmail.com
Cc: gregkh@linuxfoundation.org, nkapron@google.com, ruslan.bilovol@gmail.com, 
	pavel.hofman@ivitera.com, linux-usb@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 06 Dec 2026 11:32:55 +0000, Vineet Thakran
<vineet789thakran@gmail.com> wrote:
> [...]
>
> The static f_audio_desc and f_audio_ss_desc arrays used to take the
> address of the file-scope pointers. Their entries become NULL
> placeholders, and setup_descriptor() now fills in the AC header entry of
> f_audio_ss_desc the same way it already does for f_audio_desc.

Does this part also fix:
        https://syzkaller.appspot.com/bug?extid=debc5c305403f180c01c

Thanks,
Hungyu
