Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166051;
	b=ajjp8oUbFQ3E4OI4UjwVVnzkOPgu0Dl6ik27SLdelIMW3Klr3yFeuKw/d2ND4kqdP7JR
	 qTj67CuglGf5eGuctCwktKIN0f+oa1yjhlSun6HS+JumLfjVLrr+0jGRxIjpZ5f//J4yp
	 hih+wLd36nFE1bKF1WLKQpRwnijHWDH+ec7rbOWg9ylhEgMr2HmbX3h4BBql4Z9+FHXYJ
	 KK32AyPDDUqDKQNz0ShBSIJxPAemy7OjmoZmm493KgQVw3K7QZfsURJLZ3sFrwY/lt7Zj
	 v5oTjUUdqJq5xBHd3FwLFTQ4OeKq7/yQr7WnelYDp48toVSkIMwddbA4W2lKm4sRK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
	b=Me9vY4HCCZ3v8QPm1jgg4nZvMXe8RiEA86paV0EVA7oN1Q/d318A+sPzgHeGe3D9Q/RZ
	 zyq/TvPzD0utJyUdLGaO7d6RpFsDchYZyARqy40rwAMcRWbgvZK9R6UNf7Pj0T9YBcdl1
	 xmmRwQsCZWwuwdVhZ0ZPzDtrhP4lflbnErIPdbLSXay9maAmGCyifNAG865sMKaqnKa5h
	 ot0HhnpSagTUJkoZCQfQueL184pwAGyoBHpLw2HApRvLsgW9UEMV5hi1xkKOq7ZTggFui
	 MfgMjHzeuO3KXzY/T31BAQBrKXYyBE2I5QD1u1MVk9HNPe3O9afCqkyj1OdfCVttUEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4005606A686
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4005606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso4216949c88.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166050; x=1797770850; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=JUI+TKCIWhZ8Oy8qGJKbtVowfUSqtn2/LTSyZIrMDEdZkEJ+RlOK5s/OGvSpNIIsRX
         6rh2IflpNJW6lZ35VFrzNGP3H4PKJdlaTCePBOWn0QacUO+8bCGGuT8ACaYDFq6ETUpP
         D1/cNY4mdsWBgZZNBOuH7Kbk60ejiWRmcduO0fljUJ1GaN+zGo72V7R9Godg2L8nt0Pp
         /1wniYJCGj1pUVtP6RkJEUYe46KLkaVq077ZgVEi5M3Zs4o5i57weDbhnEJU2I20jyPk
         x8ElwatTG+fGgmn2lcaiTNsmQZjSGD4v3EBZQJSDHDsw0Czid2shvRxQfqByUwVF0acz
         k5fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166050; x=1797770850;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=KCIkvV070ESxBUfxSd4nFJyqfXqqnFewpohx1EEeiaV8EeZNHhQWsaFhyAv1iyL2j9
         yeHGLXiyQsTRdd5y+KOYMxg+ELLE52uhuxU4/U7aEc0jc8D5ljZPyQdFihH/5YJHpuKQ
         6O0otktiAQXzDyQc/CqKUuvWLlu9uRWMiB+b+sYR1b0KOptX6WbrqpNx497/u16Q0GA9
         I4S35pNFY+T5gd+rpIB3H5Ma0xH6F3gKvHiYtqFFSNBCXmzasvbrBQsTaglAmxUEzMJk
         +h8UgqC/+g4srEk0RoXvv9mgD5wapRdhvLc6TvPJF19Xj+wzNqPaKlXaAbI21EdE0Ygo
         bj8A==
X-Forwarded-Encrypted: i=1; AL+hErFyBcjkn+0EcVxojlH7pSDk3y0fCHGhypTnKTReORqDjya/LUyh1kj+HQx1Xv4UCqLjR3aFdy02JJU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/26yRz0usqucFJN0xyHqwRHmbyeLQ/+o2eJ0V2261//IoU4VH0
	ON46H4asAzEtdrRwtKqCc0NwC1D7bnkfE7VEO2HUTBQPnz3m+Kl1pZcW
X-Gm-Gg: AZFdTZdEflRzSU3TWV7LPaQfDBSj42KdPmchzvWC75bRyPgNbgXcrjs4a/jLwGNJOsQ
	VevZpBFRB411dYQnJgp2Qkfg01uMucowfjHWer5osJd8lMTbYPLZPgAOa5OXRewzgk815/Bep5r
	3dXD2SGjcybLTy/BhJDLnXw/7/REZ4Oo5hdJGPoNtdljAMZQmSv6witYs0rvkoz9kB0VTPMQhK0
	09XQEIKciA1Y8QNjlhOhCqkCgcKKbKobCyfGPSHctGqIcoD1mipEbe2nBl19UXZ3zXTS30JxM+a
	4WKTSp28OcXDp/il6OAsG7KWDjWCulCKZ385Lw0mJWo8z2zbEF9sBr6/YhlJ8L/IIM4HnOgLUes
	bjO7HlG/4/gBzpfPFhJziy2WBxdEBrcUQrVZlDZrT5NxlFiD/5QhisOv07+LE6r0joz8w0O5pyE
	Zp6iEzvyf42DSp7mnN+/xSvrODpgQI3BQXrQQruAKtYqVOlgwu/cMXZcUd89uPjlYG9CLABu+vJ
	vao/2svnkQSyCJkRQe/GkvX/xxjIHbWp8GGK5qRGXQmHLgX7vZLTZRh2V+KjXI5xJQp2mfMyk2z
	vSgJJUHyw55ETuPH1JicH4M/DINEQRhv2VNCBH43fAeo7M67BZA0/GY0yEm+O6MjLBkps0z1ltm
	wz1Oh6bCxzq/XPP/zCn2pfp7FC2A4UlN6X1U=
X-Received: by 2002:a05:7022:92a:b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b621c1c62cmr5391060c88.41.1797166049894;
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates before acknowledging them
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.9488254643265236358@gmail.com>
In-Reply-To: <179708174100.96393.11764144456235713079.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-3-getfeus@gmail.com>
 <179708174100.96393.11764144456235713079.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

The fallback passes the zero-based index of the port whose connector
change triggered it. It should only consume an update for that port.
The USB event path passes GAOKUN_UCSI_ANY_PORT and takes the first
set bit. I agree that expected_port_idx would be clearer than expected.

> As I said before, I hardly remember the hardware behavior. Is there
> a way we can observe the usb event with null updt bit?

I checked the I2C traces from my November tests on the MateBook E Go.
In 20 sequences where the same IRQ thread read event 0x22 and then
immediately read the EC registers (0xd3), port_updt was 0x01 ten times
and 0x02 ten times. I haven't observed a zero mask in that path.

My commit message was too strong in saying that the EC needs a zero
ACK. I was preserving the driver's handling of a successful read with
an empty mask while avoiding the shift by a negative port ID. I have
no evidence that the firmware requires that ACK. In v5 we skip the
ACK on a read error or an empty fallback read.

Best regards,
Lee Youngjoon
