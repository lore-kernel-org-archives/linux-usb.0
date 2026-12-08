Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740420;
	b=Wf4ocLAqL7c0uJyLnuoVH/cvRct4OGgQFkOqXxB1V4QuyN42mW3tPM6b7vt14l0vCQmm
	 2cPmtMf3D2iTZRAcyGtTz7404mQin93DPIqNBIHdBTVMgU245w/sd0koSGdJQWW4k7S4c
	 rSeN9niIs2C1knnuKzLwCFdzTxkqSpg5vNtegSQEnCwVpyRrut5XK2nt2KYnvUNiLTy4I
	 hNVI5fIWbdz6xZYiuhqzKp2ELQH8fZfV0jHbBiEYFmkUbUNv2RdmNFJG6GnURzBM//meG
	 6DABUA7u98r2C4giYwx/qYGMwobfpra6pI7I/ZkKfRuHse8KASv6HMB4N65obdG6Prw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
	b=m5rIjRRr7/5XDVgu/JOa4KaUUbpjRdj2yYQLOG54acxXAmdnulbs8xSpalFv7/A0nBiC
	 zpIXoMd2KIVr6YuSKUwPyAJlpDlkj8ielWJX+jWqyHjTdYK9RPeNuYr50WHZ1S2Bcrps/
	 ZbjD+tGtcbMfg2I5hi0wD3EtFdaDIHtdO2Px3bpyoIIxYSAry4+LUB1XodBIVLqDT8CSL
	 uR91RwU0308uk4z5krm8Hg36tGCwizHWr4bUa3sQzn7lQNB2TPOx4HOIcjqTcGpxYiaB8
	 k36ZAgvX0xyDturYh34rJZ5Gv2Vbd8/Sxx49UJCUxKvq1UjUrPKZAnek/USLmQaDaxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EgVwe/5q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF115606A32F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 14:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF115606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EgVwe/5q
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c35549daeaso8051e87.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 06:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796740418; cv=none;
        d=google.com; s=arc-20260327;
        b=EWcLR34+zHPy/SOtt4PqpTz5LEDXsVw9bl+MAER32/w+ZM4f2VzNwdCySA99Da49mc
         BNdUq/APmiwLlcRhd+DkPE+FN5igsLHEtX70zsPEz9mSo2fGmwEU42AWgVQGIw8ExwJw
         Br3RiwFRe6D+Xkn4h5527D06CPGizpad3GK9CNLgttKpt4tORIjxQDfCzwQLHtb4xsjh
         XvSP4LBjbmRMgNiasILKA4Uz4YJNr818bvjcB1huBfOslMg6+Ma0kTEBfkB/j4uLk+Qy
         7ooQU6Rejs0IuE6T6va9ThSzJIjrrBpvNXx5Qb2WRPTfeaCBeGcgK9fnDtZXWhLfjpdf
         siUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        fh=FXgORFNlH9QFFtc2MN08QuUi6A09NWIni28a7kd6oNg=;
        b=NQZEBXJNTMq20SPuDO9D9H7T3CNCpS+eM6ENhouuh7V7ne3UfqJcMU5GVGKEcifVv+
         GEBQ0dFN+W52HvZNj8P8aEwyQATLo1OaajNc/a83UGQVQ4s5/mrHQCURmzruE8UPpDDo
         8EIx6s/8fCKH/QOjF0IIbVD7OASxkSdq+EgjsofpDAzxiPJEKyWSFk3P8DXGv2xYQFod
         tdMC/sloTW/4P++nlQbf1vewEdDt+UEiOvuUe4e+95VbA0mBkkmQkrg6+tlv/MtsOk8L
         EshduHBEvTRC7E5YY0CA66NT2I5lFBL+nG5ptgRcSdcgak61c8DCaoM6VZG+HNDswRiH
         fOCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796740418; x=1797345218; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        b=EgVwe/5qWRd8ninx88QxEDD85Wx8MZFml2tATZ6KMms7yOC9PvNH3aho583Acz7C6r
         IfkDhMQDqM2Oteke0TK8Ds1vWNgRoV1ijL53EVxz9DWnEc+nyLnIM3aCgYjAZ+crjpt9
         cGXSyf8hil1Pl7dJvF7UECBHfO4yz2VFexg0zsGmeNQbP4UX+Ft1AZxfEixd0mWmNGwi
         EFh6B9HaJ2ShTL7zt2DkgBU/sp1LG6vjHumyFCmn7Bgp6lzBtm4CkpSUxNNmzBtu3si4
         kv30Ft+MGOCDikGnA+BoyS5lf+bBsiyroFZMyt7zIpjGZtMBjfG4UgWhACM9GIgwIvUT
         v2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740418; x=1797345218;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        b=R53My7GyDRAO//HIBqfzwofYDz8q+m0anme9L8Ofkg7ZPkiDnqryanynu/OOugXy9/
         ubDR9FniW4gekGcA5caT+GyLKxvmg7adsbXld+10LcZeW4fACpWhcflTDGXvBVOZil94
         PjvDfDWoRlskgr2TB560AH/UEn8wqBzyHlyLwrNcaquUkvdVfyhBiGxki/B14lpkvx5/
         mQGDo9NraOXr3+Vt2H2zQynlnRMqEzTCltWd1N8zU/zhPOFjRgJQwmkwuPSJZ6BF5OUw
         STMiyxd0ZP3SLRg9OffLLbOL5cNZI0+3ABNJ3gleutWCxq6oRYLpaW9BhcCQi/lAh5FI
         wmAA==
X-Forwarded-Encrypted: i=1; AL+hErHGGy/sAGaW68gE0x3UTplZw3yE6gKbKi7SyoZ23IeT+y4ONZliYR81LuL60PmcmjdRTw+pR15j82E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhovpZpENc49jAfWVTAImko1FUGuhsLOfmYIqW4W3KopDBGKIP
	cwCt6TgfcZg3OMd/h2aO4mWLRoyljBnCVxb8ujjUVppVPCJ8TIPW47XPDYa+NHhIm83/feEqwCc
	UtcZPOBJ+GqMO+7D4YGhOsxWrepOntr481SzliA2hGGM/e7Oo3KGMpuOB
X-Gm-Gg: AZFdTZfZzcqk8cUvGUpp0i1vDnuJR3v4b4w6+b1ih7KO6Tv6cCRYOftiXus/fS/BU3t
	tgq1nAU07sLgTSlBBqzq36BJkInIEkzDebOqbRYqF6krKhSrFUX/LpvJwcrD6fhHeBIhd9xUIqd
	kFdgk8e585jKFf5zHUFFJPIEgGl1wcEdSnI//0TNJNKoioBjeLQ8OYPhGsRQoY7HgChHKfLkBlO
	UUKhVouJFjbDX+c6UX/ZSM5+PhhM62QypCpdkAxK2CKoSc6WIe6ANzMx0p1cB9y6P1pPME08Akv
	Jo6Pv1Dot4Qa/KUyqT8Ff3aMVK9Oeil262CwmRs9bgK59VDJDSnQVOhY1UNHE36ZDw/cFQolPWq
	eE67tCyoa/10zh1H3EMz9VgT8K0CzDEzLXQY6Gn4q/mOn/esVolRHF2CN2cC9NXxrCGvmmccPds
	FIyQ==
X-Received: by 2002:a05:6512:2c8e:b0:5c3:9b97:dd08 with SMTP id
 2adb3069b0e04-5c3a955e5bamr102185e87.0.1796740417149; Tue, 08 Dec 2026
 06:33:37 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026112206-lapped-unvalued-8696@gregkh> <20261122115639.2912666-1-drunkbatya.js@gmail.com>
 <awaqAnBF94n5t3sC@black.igk.intel.com>
In-Reply-To: <awaqAnBF94n5t3sC@black.igk.intel.com>
From: Kyle Tso <kyletso@google.com>
Date: Tue, 8 Dec 2026 22:33:20 +0800
X-Gm-Features: Aa3M54osDzPNg7i27igPaPV15lVIVbxjD_ttv762IH_ADUW0Ha4n740KG-lI8fk
Message-ID: <CAGZ6i=1_uR-_vFWDJx0iPe_QdWSHbACx0Ec4F5KVkbrncaf=fA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: tcpm: fix missed frs_sourcing_vbus() call
 during FRS
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Max Andreev <drunkbatya.js@gmail.com>, Badhri Jagan Sridharan <badhri@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 22, 2026 at 11:56:38AM +0000, Max Andreev wrote:
> Since commit 0908c5aca31e ("usb: typec: tcpm: AMS and Collision
> Avoidance") the TCPC reports sourcing vbus while the port is still in
> AMS_START with FR_SWAP_SEND as the upcoming state. Because of
> _tcpm_pd_vbus_on() ignores this state, frs_sourcing_vbus() is never called
> during FRS.

Nit: "Because of _tcpm_pd_vbus_on() ignores" -> "Because _tcpm_pd_vbus_on()
ignores".

Otherwise looks good to me.

Reviewed-by: Kyle Tso <kyletso@google.com>

thanks,
Kyle
