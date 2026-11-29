Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969962;
	b=4LCWueNUIeKKmkWZh/xP2NAYWan38jDMpFslHKssZ92gZiRqJMYMbqj7AuJ4VxPorEve
	 Y4RwaLlv9QrojOfVRhv7q8C5U8JnlX3U1FXOFjK8i4kAstin0haHyCrfrCp6H8aJIRHO4
	 rGgQnE852JvylMJQI769iboU3Icg6jUjJOxcXSsvAtA08OcD4VIg5ZgxsZczNhcAl4Knv
	 hgRkBqfxHlruF7Is6HbOMLNxgmzFS71I+8DUJGOb+X6J6jE969ZKmdRGWK/yyhrCaGGgF
	 yk5fpTpCvQSaaOYo1pVmr9ZQM/ZdYms8uskIPu+3jhNz7P/8fcoOaf2uq5olHlUpFHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jyt0T6wB5WewyWnhZq6LVx9xpqJ4ocwNZnKU2URdDjY=;
	b=ZfkERujqOUY6JTReLkiLmUgXhVFdyhAQi4SgtOqWIxUVFrjXiPoNREjoH0YIbW2XXoZD
	 nUvo9/BWa05ivRnKv2/xovtH0oKZvuyNsZTlQriKThcCE7URH73IOUTENdr5AR91SVcvA
	 u+439PMsd8zmZwzn2X276bROiy9QdCAkCHBjhdTEZxRtsHknaIiqDp4lt50dRzUKIcwEk
	 9fyNU37OoDAZ7HF01DQ4LkBfSS5TeO/bSZ4i7f6NruUsss5CQ7RilnrBLA+bDXUeGdO4Q
	 gjhBSFiGuj19tNXZGv7ZdNd6MW0kPQVS21gYvnOg9ANJeoZaWJ+F2t5Kef9+O/qZb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCEjNgXA;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4BD606A323
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4BD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCEjNgXA
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6767d92cde6so10332639d50.0
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969961; x=1796574761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jyt0T6wB5WewyWnhZq6LVx9xpqJ4ocwNZnKU2URdDjY=;
        b=UCEjNgXAw3MJugH9EtF2OAXFsmkqbUMBF1mP+Dj/hK1pXg01b/dEVQvSdkbrJ8B+M2
         zlaQCA+z+uZSRovgoMsxf9z76v6wIDt8qWHQsrszNnFiVTQ/boObEcmK/G7TYk9vKKpa
         l+GAuqZYB0gnOEnWwXAL/GvyXUXhhWQJTafUfh++rXuJRH6hlUSLzyR/F4uj4t21CZkf
         VlGYYlVCLJgBz5puU+S5ZyB0rrnVanet9TfWZiaTcH4u/zlY+4/Z+SAGbrDopyAMeKgE
         CpsOTWUYey6t8rPHmYD8FdjhYbnMz9d6gp34w5FEA8Hk0TsL9m5sr/MV+CdBUdes4xqL
         bAhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969961; x=1796574761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jyt0T6wB5WewyWnhZq6LVx9xpqJ4ocwNZnKU2URdDjY=;
        b=UpHHM3DolYfAgRNWe1KsxKAtya9aly8FG5l+r1Z6yskwTMpxzVrLS5neL+IyEYKlxS
         SESRha1t0RbDiF1PHUM+IpupJ5D0O+ACtdbIieqwg2TZ7BypC84SmwojlOGXBQBhY3UO
         8DU11iZPixCOlCIZ22qv4XNPj1ExiEW4/XFLS1ul9PlRaHVLieEkQeizMPm9ZUrPw9uL
         kPKo0Xd8cR6YRWdvEzHEen0UaMmenwnKvqn92jShFQ+eUOjPr7WtsUsY/miyJSwUFqBp
         0G8K1eedC8dTnFhuMPmP9Hi48/C/RyGPbxKiEN42sWYaB0YPqtmvAVtEEq7nsUJLSFYa
         uW+w==
X-Forwarded-Encrypted: i=1; AL+hErGnpeZf8U1vaoDGPsDjWgI2L4WSy7+SpVuTXulmLVbQ6vj+i64bQBtj+ryT8jFNUKTSi13PmcIS4I8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8THZhrqSOfIaD/6YNCi9JBuGE19zibyOCxJcgqLYXKCUB3DJ4k
	sfYYFGtpabsqMXpaVfGgzNrorRwNj/30XQ2fY8kdyv9pC6HSyZwW/Xri
X-Gm-Gg: AZFdTZdvML0tvMhMVB8PFoxVeQYnRyrDNDHB/bfhzUXBc3byqEgaRUsT0Q8yzkoDg2b
	vwjq7fM08jcBBEE1DTkDeBRlu+mvR7o0kQhV0KZHD77Oq6kulUdFz0Ujy7OTZCYuGg5CIMijXNp
	WiR1mrldMAM//7FQvqpQdECdiNjRQP8rZsypIfo7iyHJXlqXQbJuSmrflWDFySifwSXioS8D3zN
	5ttMPjAyvX+yNkmr8UD/3ccwmFvG8W/n56YJrzvrmgJnKqrHwBTV1KrGI7NgMSO7F8x29RtjdDn
	PQQTSNJpasfP6HMJLrInCrLCWGNWhgqp7an+QSbFP1LAGL5Z4KvRiSfBzU6f3qELU/cScR0zd9U
	fQRKPE8bmKuYFaf58ZT9QlDw8VtofphehTPnztWXLyDxZak5P/lFQS0ExKueEqii2huTRTooIkw
	MEOpU2fFaYftZqYs25uZE07oMCCYxS5F2vsHWx0cYT90e1nTnDIzlOa1zdLSNXXcmCb1AL5Fcz5
	UO/CvubwW7GqMTjKioWxVMTYEWoSnanzd9jYeEGZCUenpxjJhYMPNsmyba3WFU0lz+0Zf56mHj1
	Y9qnXDEgN0JCsoztX09jT9f7WN/3qlWhRFqrGH5j6PXaxy5QQG4XDugwLwhAaFH8vXwfwcO4wNj
	S+Ob5P8UnRB5zPa3P4W19Bm//WT0Li3JhXOntw8heNypfcIrh
X-Received: by 2002:a05:690e:bca:b0:67c:7317:de93 with SMTP id 956f58d0204a3-67df447e7f4mr12689874d50.91.1795969961574;
        Sun, 29 Nov 2026 08:32:41 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm13931288d50.10.2026.11.29.08.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:32:41 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [NOTE] usb: dwc3: qcom: .shutdown = dwc3_qcom_remove double-remove hazard on guest unbind during shutdown
Date: Sun, 29 Nov 2026 11:32:38 -0500
Message-ID: <20261129163238.328412-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026112907-slush-much-3aa2@gregkh>
References: <2026112907-slush-much-3aa2@gregkh>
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

Understood, thanks. I will bring it up with the driver if it is ever
submitted.

Felipe
