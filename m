Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518567;
	b=lGaVAsKDGsB7y7pM0YADIRLSJaF9LuOtfCTi3pi6cJBLai3ZmHzOoIfXmna+p1rzOriP
	 r4ZYpsBRdS0UgCZ9d6AaDJsWunx2fNMS4/JxOJ/ElLUBovsIHarbzyu0hHDWHphh0m9Q6
	 iffFcinkUBQePjYP0j4JQSe/6WyG6asDyIaW3t2Li9t2NeP12EdTANIxjBBBFSaSEYEQ+
	 omRLtOx/r+4vcGxBrPBJAOwrGLSHqPrWiN56ZTB/82SuWGCu0Y4EB2tC4Uk0AR5FTgPRQ
	 V7EGMNiY9Z2wU7EPXOpdecNOA3/G/XC0J/jD4cLRD4eWBBskdwiREw5SELCI1ruxOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
	b=RQBnHdeK+3H/XyDBBywF4pzTVieoXjB0g39ya/mzn7SQ/FAj6V4KcVBMctKbnR2RBu2c
	 M0LasLUm5Uwe3XltiNotl0pTa2vThqQ09pVK0ELH8x1dcOg2S9kQHleOaFL4DmSWGznAC
	 e5HxJZFQH3BbIgA2utgmtPjemhXMGLBGards5mITxoTqbFUkyhLtgqFQBNBSfeGU6gfc7
	 pF5dAaoWxG02AbzjqwAKhjO2jDFFQ6zDXljwRtqVUewHUlwjFSBPTIfb3JJwd2QM4DNJE
	 cOrMHq2flk1Ab5LwLawA2tUnBm0qdIPq2GPz7e63JDb++MdOj6byJXiKWm8e+4YVt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bizVyNFk;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4521606A68D
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 00:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4521606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bizVyNFk
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1078181a91.2
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 16:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518566; x=1797123366; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=bizVyNFksup76EQlSVuGKgMg6j+yDtZKie4zQh1kHa4qcC1rpwAQ2kw1fJT9mJd7+i
         tQaUHkBrVuwMvEqdoD3ST+7FtP+SQSU6+sv04KwPjpZ5sVOniXy6vTpdlQHN2wWxzcpo
         krKWmFaKwuC5PpAqEbMrGoE+nzXF3DTnAbeb11CKS1qDW5aiOC8BLf3OydgAclvszv0c
         RMXDCX2XiZKK9x/mZ9vCI1f5JvJadEqylYXzdNcltwZXWXcQKpQKa6/7emBnFAOjsjwG
         f6bcnt+/GkeaW32K1tOT6ehHDI5SIxtvFhJAxC/Sgq712ciijaUdfDifQaMUQU9mu3VM
         WsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518566; x=1797123366;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=gUnOsSEMA8KQgS9N//ejcapjvKHIfeKGHN5btYS6+J9kgc1RRDRvbThIWa2MFgaSai
         od4k+B7MyIXBPk7SCslDT3iRjHAjUcIXaK7mahxv9Czbn49oGXBY5kTuEqn8m2vzNvMp
         ldqaY0opAtegSrmtUUNPIQ2QaEsn28a8jpL+GtcBiNi6Bfb4lxoqQFB9QlAHdHep64ZJ
         xuMD+LrBeQ8NAvuzp7NgZemANdGDCHYPMBUpQOA58JQwKhYGA/gBDwL83u71p3YCav4t
         vBZfqt19i3K2caTph36OyfsJFctxNsXsBKwFrWDe4rSrXOMK6TjaaDQXLgElPHilhtL+
         LY9w==
X-Forwarded-Encrypted: i=1; AL+hErHxozTyDAdj9MReOTtQ+9FNIgDuvtkTv7hG2/cLML41LnDQWMZIORnhVO6oy+dc3saxo086sshmHR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTvViyxqXQjVZTzwcNqrCfaGzv7/bwHvnVJw64u1Yu+22o27nE
	HENvFFsIaw89WBB+MTi0ztK4I/JySkQANG55cPq+8S7S7Xx/NYtqM8l5
X-Gm-Gg: AZFdTZcuX2EHMIzAeQ4AycTnoOxo1617XoOiJD00hY3GAYflTk1EL/dyDuSK/DtHv5G
	b4Dta1LKcL4dO0Bhi7RbR9QJeJdnirR5xGrh5Ml1ZP9sYnRjzAXoR86CG+BgZM1ZoZQRwYO4X/I
	qyqctcvBIAL4dPNscNRtk1yFlEiRHOvNaHp0DP2gJOrboM9wMmLGay0MV5vIdCh76/OEB2deW00
	m43EJTwMsfyL1wM9vk85MVrXIR5D+Q7hqtqN0y9uMIY0uXh452Lirj+d6clo+NVYeYX4u3EohTz
	aUp3GZj/Z3KDKuFF+GW9+MnNaKuCTVuslS0pnSH7dJAWsImMNWyN0PaFTrBIZoNQL3Ayt5jEX/R
	jzcK9ZM+dLkfQbetrEsN+YJnz3JHfESNb7XhzeD4OE6ZOWCe7QrJosaVzyIv/wEp5uX3CbQ//ER
	WL54ruSBZh/uE2cL7A6JVQQlWQMOBDHWP080Y482NpwBUeW7W/efEHZt/ccA7CqvWvkeasO3l8W
	Xg9MEBFO5bydgyxQfA17RqZ2cblGuZfF8tgjJrxwCJrnokmETS5DwZNQ0QsMjYAcQKATX67XZ7m
	QDxzWYLupYYi6tFtNqWttKF0tTqIpwZxJfqWYAOtVZ6t//eOPprvRWpfWKStRJoApxh7o4MUM8P
	LWEQq7zasQXxyULNrNzyi4FCrO+hIf42bFnnuM22+mlTW
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr6232221a91.5.1796518565971;
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
Received: from ip-10-0-133-213.us-west-2.compute.internal (ec2-3-42-157-84.us-west-2.compute.amazonaws.com. [3.42.157.84])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm3118979a91.0.2026.12.05.16.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Joe Wang <joe_wang@aspeedtech.com>
Cc: Neal Liu <neal_liu@aspeedtech.com>, Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 linux-aspeed@lists.ozlabs.org, linux-usb@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: validate pointers before
 dereferencing in ast_udc_ep_enable()
Date: Sun, 06 Dec 2026 00:56:04 +0000
Message-Id: <179651856449.2285.12959616748149535994@gmail.com>
In-Reply-To: <20261203072647.3026031-1-joe_wang@aspeedtech.com>
References:
 <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
 <20261203072647.3026031-1-joe_wang@aspeedtech.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Joe,

Thanks for checking and explaining the usb_ep_enable() guarantee in
udc/core.c. That makes sense -- please drop this patch.

Thanks,
Mitsuhiro
