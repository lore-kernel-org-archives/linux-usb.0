Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935691;
	b=YFALFYEaHOEO77JX1qSHrTc1lShQ4G2esK/8fDGDdDglb6M5BLQ1urghwpQVaVUS+7OH
	 A2D1LN+hMTC63F64n0YYQhgFb9p+MilS9eXRBtDbUkdSPGjcvj5/EGf8juR4w1B0qPu2S
	 asgxNSf6Ui9zTCFaIB6hKSTCvI/FBBpo6o9N7CWNfk2MmrX7xA5pAn6drlFAOYfuuH/sV
	 9rUAKQiSR70DtAeVlEixjhvXjCNURUxcWhGVr/gGZS/wSgPq+hLp7g66KMTE2KI40qIRu
	 IpQ7kBYl6W1wmYAtKVGEKLh9JJHLZMfpd91eKafewkBkwYEfY5VBJSqsGQYBoMpqq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935691;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 DKIM-Signature;
	bh=b5+EvxC/v/s9vyF1wjqSFWvhx97ssO/PICqvnds/Zto=;
	b=eLSs0ZtO2+PEMNoUP5QO7Wb9tIgRDkTptAZHkPi7eBqfVnhcpB+I/MwQJUeZX7h+nQrm
	 p+1Utg/do5G0XJ0+7Wri6vxxKivhvXrZgnd/qupr3soiXOq3RFkQYF9fVA+/4bUlPlEk6
	 3zgBCKHi5FkgyM2z2ebvJ5Diegy1AiBqMfQyeWzXhdwNcFJ1Vv2kM/9Auw1Mvh9Zz7EMd
	 VtCN70CbpXFnKq/5MLOJtHyZIf2+rQqtzC+vswJuWTfY2MlEAIKSEqGm3Ac/JPTh6f4VL
	 LJaKh8YJJAHK/E//Ukdzp9RLLUqjMWI1eHdhJTPzqHLeWo6PGkDkMw1JO7Ya5To3RfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=c5X+CXN4;
	arc=none smtp.remote-ip=217.74.67.49
Received: from smtpo49.interia.pl (smtpo49.interia.pl [217.74.67.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A28F606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 10:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A28F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=c5X+CXN4
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Tue, 22 Dec 2026 11:34:40 +0100 (CET)
Date: Tue, 22 Dec 2026 11:34:38 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org, driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] driver core: bind an already claimed device even if
 drivers_autoprobe is 0
Message-ID: <aypSPporLQRNYe0D@nr200>
References: <20261220083029.57763-1-vineet789thakran@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220083029.57763-1-vineet789thakran@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1797935682; bh=b5+EvxC/v/s9vyF1wjqSFWvhx97ssO/PICqvnds/Zto=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=c5X+CXN4BjQRg0IMjCi4GPVL5NXGks+C45oywN4qMCgMjM6qVusWKEbypASN2CBA1
	 ClwRq3z8tvDi4Xm6s2doDAiNtDiLIxViLQyhECXcLDcxB2Qsbml7j+yJDvi3yaaiIM
	 awG70G5FZpDOScAGrTxqzHvRWD8x2UuSdP65M3Uw=

Hi!

On gru 20, 2026 08:30, Vineet Thakran wrote:
>  (...)
>  void device_initial_probe(struct device *dev)
>  {
>  	struct subsys_private *sp = bus_to_subsys(dev->bus);
> +	unsigned int flags = DEVICE_ATTACH_ASYNC;
>  	int ret;
>  
>  	if (!sp)
>  		return;
>  
> -	if (sp->drivers_autoprobe) {
> -		ret = __device_attach(dev, true);
> -		if (ret == 2)
> -			__device_attach(dev, false);
> -	}
> +	if (!sp->drivers_autoprobe)
> +		flags |= DEVICE_ATTACH_BOUND_ONLY;
> +
> +	ret = __device_attach(dev, flags);
> +	if (ret == 2)
> +		__device_attach(dev, flags & ~DEVICE_ATTACH_ASYNC);

The sybot AI's PATCH for this issue (https://lore.kernel.org/all/b73ae1ce-daa0-46ac-a67d-300916f56d9e@mail.kernel.org/)
used sp->no_drivers (introduced by Rafael's 57c59c0bda8b) here, so the whole ACPI bus is skipped. I
guess it is worth considering? Not sure how big "gain" would be anyway...

>  	subsys_put(sp);
>  }

-- 
Slawomir Stepien
