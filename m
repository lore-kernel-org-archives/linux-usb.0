Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126334;
	b=xuTZXWxszjXE9iwo4bPVOZqhGEw6UlCyrsz0kHb41ao4mVpqlOKwouhYvRvtGEuRp93a
	 T3foX63rZghbTzoNcAwEM1tZ5oPohxbDq42TaOFqHAdJVeAgCVnJt03yfnhZev81RJfwT
	 HZCjsJ7sbc0ZBcsZnCB539SHY0GGT/n+jBEAeJLXge9dAaEgcpKOwS7v+Jj9fjkevMbb6
	 NjyIqWqXl6ZDzG694s5ccmuGGhmIM1rQw5lTb18DPh8BARejz8YCIbKDANr2gX4h49ZuN
	 t+fa0SKx3w8P/K5sw/EVm6dXVtxoS+zScEOK4V5C8WvzWiXfcGB4tDRpzxGqpNEi76A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
	b=Q3Nbpekaky8j9Bd7lvq1pAIpW8/q53tA+r1yQ/fiYzpB/Sl9ODj/kQdQPCZbX+MdF6Gi
	 xD8quwrcjchxTDZoWALq98jhnND6Sz+Q03nCmu7tH4e/ghgwoLkWCwmHvVipODm8m5ttt
	 01FFK4yddlHRKzrLN/ZwgiB+4b5b78OM90NJz59ZmLiTuy5n7PFXhHCKz6keFhR5yfPx6
	 tOVKqJXoDhdjvp2G6qdA14drw2R18+wm/sUYPm3xiCAvRWFoS0m1bNIOk6SEH+5teGIuv
	 xwITLJBn6e3w5LNeRheT8CJXlotpL2EG/JDHJN1A5l7j1ozG0hqTtzj16IJoEX9hutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=duqnoHdM;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76642606A334
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 11:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76642606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=duqnoHdM
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-170135e43c7so4596215c88.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 03:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796126329; x=1796731129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=duqnoHdMM2SHzR0fs5/ZJ/XEJCEX54LB8dC3CB8HGJc3jn/Vu5Hthdtgx78RtNrNJu
         3dLuT0xWQWGoOGM4TwoEjoG2di7wxoI4a2yop90HMzqdU8HZyE6NktA3QypfQRPrYN9a
         9KwXmB8LA4w/zJEN3kbZ0NphzjwysKPjh8lKpAFSXZF+KJbGj56w4n892mSBcfs7cObK
         /E1UkCQ6j7C7Nht0HGsNhTIdJPeWO4wmz5ZZJQQeK8NuU445AwiSl4UV+iSs6IeNO8US
         nDdBtSFdnMyU+uUDiv65P7ykL2HAC7+26aSub9CT5Nr/3dXfV7QymNf75F6b+Lf+sdTk
         EJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126329; x=1796731129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=HfstUbvPcoWztMzj7li5D0CVNUZ+ESjbZDSMWj6jOkjkoekclntl9m9UMc7AWo6YP3
         /9f5bRwe7kw/9lbv4K6VO7qXRit3++F7v4wLrMyYIJSMjSV0DQf8271XYMF503KHLlFj
         1igU+7lE5I8z1aavr2/v+v155NsxYWZF+xaYkbyhYShuNlk+WIx3zRML1t6a+72Reh9I
         UI9yCJKLZIPx2Ks1prdjjMKLyWAeAyuadyMi+BXz9tXKxHy0bhxKAJOhDKM4W1lbJVwn
         +DvlkooFMdZn9V57REUxO3dEMbRZhsLY6UE1248l7V/yG8BKkxtrPvcG+kpuMHZVzPjy
         5Rgw==
X-Forwarded-Encrypted: i=1; AL+hErGyzPZJhME8+tdKjvIYtrVEveNrHMvWwWO3+QXlYpt5nEe77HSlkZEidCEPgMHTrXv9B4c91X6Mlhc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8//AwWf/elttQ14EOoYrxp1X/HKl94XcZlc+iLXTCgtpxfwjyF
	p+iv0rtdoGpQRPZ1ad075VP2FMQ8JJ7L6dxd0ehUnfjyDjSaonuMDkTlR/VW8L62rg==
X-Gm-Gg: AZFdTZcB56vh9SrMytCTA2CIprd7eu1MCnmb6tmWyASgnOTLyEkt9/uy9/6f7PxirO9
	1QuEcBWxuXUZcBpvjqkoeadmjirL01R7LGYmjVccT5n/4rZbA9MWr17BVTxDa+eNXtCdWp3FrVK
	pMsIgni2i1oJaEs5XPiKfmlk1TFm8RjRoMncZNvTT6rYKNgESfuQT0cNoPESVKp6HDSGTS3c54+
	M0iFxQdniUhmrpEYGpbfxx2bs+wDWLpHsOZFciCSpjjstGEsAPC1JiVd7zePdTdDDaDSnaU1+DH
	oSsfOXZYLgO/GO9HNiY0B0Gcl9Y0IbgscqaD3Lc3XHAPwvvbbIi4oj+qfyCRpop2QsH9uogB9kk
	NXzcK8D6Zu7UOnC/tddUYAAK5hScUVu6+fb12Kuu/TVlZArxpq4fCzx1vyOs3pqcv1VoKEJQB7j
	5SgqyBxRUUc4YEQ97w1mU4AozYdSE44zgm8AQRFKCve6ZElLKwToP5SRdGZ7S2oRCxVjGHbhccR
	cgrSwM0cHYyE7NuaIydM/gz0bDuIrSKBIl407JZFQ7wotGWfRwX4wHuk6x1qn1h9ClE2goFvfK2
	VUNgxCf9YN9V8UuJDsnMEwUlzkvNmHZ7e+KlY9nvKpewGRxhJsz9B/WH+L081hZXLm1Fy5sZV3B
	g+UWgFyjuzJukHDgpoA==
X-Received: by 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr34340099c88.39.1796126329454;
        Tue, 01 Dec 2026 03:58:49 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm83957010c88.1.2026.12.01.03.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:48 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing after the device is configured
Date: Tue,  1 Dec 2026 18:58:42 +0700
Message-ID: <20261201115842.3173386-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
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

On Tue, Dec 01, 2026 at 12:53:09PM +0100, Thorsten Leemhuis wrote:
> See "On the BeagleY-AI, this results in a probe loop, which has broken
> booting since commit f918e3804498 [...]" quoted above, which is a
> 7.4-rc1 commit.

That's right. The bug in onboard_usb_dev is old, but the regression is
new: the BeagleY-AI boots with 7.3 and stops booting with 7.4-rc1
because of f918e3804498.

Maybe the best solution at this point is to revert f918e3804498.

James
