Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166049;
	b=d40FyOGPFQCAnmp3t1ViR2g78SGcJMRDY6pPWXog0N5nhOgEba1uvT6KjgCTQx46ga7M
	 G1xVNuWkmlDRAu5cz9rG7vyPmJ2XdbnFHzxu85Fzm4CwjAe2bIFgj4pyWI9jdGPFjGJxe
	 SojrXTIUnMCMUu22G19PkwDUd4OJRZ3e/nw5LBoJToOQmFO+bS1nKr3sr5BTR97zP5xWY
	 QvftwfzPFUdesQiSz4Ed+iplPX7V/92lSSGhBeB5uYZHXMzXudYHD1AjwkXcsZyDzqSMJ
	 av9jOMyug21flPvsqVyQaz0aDgFVtrTiY9Q3y9cqN1ho6T5IhMU0q2Gb5Wucl6uUyNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
	b=d3bGfmqN/uyxaRtYub/FBEcFBU5ay04fSdMheY1E9Q8Viek+Dfvu5baS39Q2iGJ6bo1E
	 aasybTWWvd6CcfbapNE+IbNUoDRXMkoMGr+2OiDeprK7OmuAa1iyH/9FUxyBN3/lki+K7
	 QLaiL9FQ3TAPcEGwAuoqdMok/Ygy7oux98HZrPYe71IoLm/a1t6vJQyGtDBDgrUe28q9C
	 XVyttGADXRHDdeDCNCtUH6TPm5ontylz+T8JzQwNjtxUjMdH7tI41G07T+qmtiO7IQJ7R
	 AfqaAsn0I1oNzl/aRLZJmqez/i6VP6a0aMKRwzk7BfjGSkYInLueGl42CMFKrHooQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8118606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8118606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so3743769eec.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166048; x=1797770848; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=FtwVacdLBvi9E0pOSGZxGrPXI8wBQKq4xgKaOFUcrcMgJLaB15E546kDRz4w+uxbUT
         J2YqSQ/qPX6jYEbDPuvHWexODCJSx1y8Y1dD4zkkLZv4FBFg4TAusGfwzxwlHxKX3HiG
         pAcwfeeWtybBL5lVwXfEl8rylyZHDcGk5vJxDuzBrqjVwD5NIA54pRyUq+jH73yRdU1K
         oZoyLNHEtVNN3oin7xOalmZ3Y/6XE63FMbaKR++HFgxd8GigPvk+qceYYoov19sucopH
         RIrvP4cHwQLohOE0YaAEld2TN5JcobboydYxWrajgoqKl6vofp4CM6Xi4sgwH99aA8FQ
         SlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166048; x=1797770848;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=C79T/SpFLMfmhqyNMug8UtP9CEAFPvYZ282VCrvWXafYtzhUt9ezql6C0nLiYL/ksp
         cCccT4sBztcjftdwoZfwP5OBbNjyHIB3ZoDr9P13wsTVmwXAjAidP6ap7IIp402mKT2z
         cVgvNIHTQPkIygBiVyxvZHb9jQVv5z5wgYYjV1JTbbkQ5PRX3xZtAvJPZwzlvqelbXe8
         TmHsLMbxmxjnwgd81CkfMA3YpHVmFp6D8iZTiWUYWNrqtDzrV7+zyCtsBbPKWIxuLSJt
         vWQDkCL4vmg+5R050x71yi2tTL0jLtfc7YrYJ6iHkqIvOKjUrdzvP18iu/3a8DoIaGC4
         TJfA==
X-Forwarded-Encrypted: i=1; AL+hErHQ7tfZK1j5KbSoqSn0e3wvLUzqmS//E0G2BPvHiEIwg7JI/dzfBPOJJ4reD0C1dJuiYbATS96CMMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+3KB1iQjd61Zh9kE7gzniJeuIAfawfwX1shrVj/SycdZKK5+8
	quu3qo0jTz6m9sB9Sv8M9XmhxTTHmcOLtB4rfSwmXTu3fv+PSyLG0+km
X-Gm-Gg: AZFdTZd2Y0NqLs5kl+7b//icKKamnSxUF00gusjYddLOlEcKz65XHaCeWYyFQbpxflC
	SzTtfcVkaZGx0FtMtvmT5771EE+Dphpzxox6IUjWjXFCWUTpb8afsjG2L+slV5EsEj60jANwQJy
	cZELSHKwbyL+tBhTCwHQjVUKVRVWJTF9qzUWf7o94v0qHTNUDd4jcT2l8vCKJEsuuSNLTaMum0v
	c4VtrtP1r8COSYroBRXy3ChxTrp7F+g1VOrM9qTW6z2Bv1pH6lY/tz7ASlsafDVgJvLDIiAQ6IK
	gGIWkgT5e7HlZGmHCDZYRXGGDdBqbOSmd6x9sqH1RWflfCWm2poeFtERSaWakAdvlasnKBDxa9f
	JpXHoXhddENnqB38hKP9R5LYUSaFrsZqiqKk8ChQuJJwe5sz4iQjvDDnVxT1sf21OZr1olNW2JV
	mU03ljYZFJmNBPv2dbLQ3biubxWjiObr1h6aB9D4CZ4r9lvjiRkEyYqWaXtCLR6qQYG86CC03cY
	gc0Fz/0tKTbmQf01mvAZ5uDw+vSBZiQygRrN6Y1pzFnILmnz6lnAQZBj98ZheTK9Xx9fEbPqU7W
	xu61CV2dGBvEB6/ZD29BA88TzBXuqwB0ekk4Oa2HrSLFluayW6yopqPIzXT/ETBGIECXv/lHDIW
	UNP4qNETD5/U606EG4iAxsb8zGxuuDZ8jq63y
X-Received: by 2002:a05:7300:7313:b0:367:185e:867a with SMTP id 5a478bee46e88-389fc9a0d99mr4763651eec.38.1797166047758;
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector numbers from refresh
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602066.49732.534304374389854273@gmail.com>
In-Reply-To: <179708174099.96393.9216386841992281434.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-2-getfeus@gmail.com>
 <179708174099.96393.9216386841992281434.b4-review@b4>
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

I agree. port_num makes it clear that this is the one-based connector
number. I'll use port_idx for the zero-based array index.

Greg picked up v5 in usb-testing on December 11 and it's now in
usb-next. Would a small follow-up on top of usb-next covering the
naming here and in 2/3, along with the fallback comment you suggested
in 3/3, work for you?

Thanks for reviewing the series.

Best regards,
Lee Youngjoon
