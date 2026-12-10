Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895786;
	b=jiZ9B0VGB25K7zITp25RC6blOpgl5uoD8UddL3DImdJf6rT8V1pxLx5BV36gCZaMLivp
	 q3Jyu/LSfxppXwdfO29IccQ66RA+GjPizru3dxAm+p/3GDr6Jihd65yuTySkX8n9fGUbM
	 VHnLihZSjsNJhUzd7TOZz2/ZERdTd5Qu2VO4a1769y33GaK3c0L9WRfleZTf4r6HwEABh
	 3a7ExlzPSm8EQEP2hMDU9kIDN5ii5xC1bZdxDGCF+Ed1PQhqe0rwKefXOwfv2qgZkh10f
	 KG07raDyWfsjHqTcxbB3FvhPTmy6/TJwCPIgQat2J5o5BRgEKmAnWhTTeFVcL+iRmFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=K1RVQdEStNAemUNey1nxoyPdBjaOWWluVCWOtBqRPOk=;
	b=Ej80iP7ft1sBOr9FHNNX9NTLtX1ZLb8AexPN2SsF31/GJiV+F4Mu7rzkJTmeIFzr90WP
	 pcokEsuiBRX1kIh48t+TKEeBlmDgW5qthslQLtTJCbMhBYksbkZbr5uxLgKFpLagWiSpU
	 M4nS8+JklNEDpOW2OIJBTmGR4R++o+Ii1DJLWRbf1F2NDJE6CGXkO7tBiqf00RfF9MB6S
	 bYOzolmCqIzVy3ZQ5XB5fLZ6vOUJM4Res/4KpLBWKKpfxHbJ727vUO8df1jNqEbPa3ZvM
	 /kHW5qdrHWEyGIyV+c/Ek3YQt9RZwfsRQiwM97LtmagcmBJ1KHzjQvFF0E9nN5nmM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Qh/NXL9p";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E03F606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 09:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E03F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Qh/NXL9p
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e09aa5264so219853f8f.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 01:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796895785; x=1797500585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K1RVQdEStNAemUNey1nxoyPdBjaOWWluVCWOtBqRPOk=;
        b=Qh/NXL9pL2SHum+8uN1Nkca1gfh8ALemegFh5/4je+tlQwDuZXoDoldTbLiq1QiHRr
         b8k+Q59fZUKQwtWldCw1ayUX/hL9HygEPMxfXTP5ZZFBdNn/laXJ1vUgx/iwLilX8Rvn
         rRCXmvvwCbAugZ7Ks2BzNe5ujnW9GMpTJWJn0KX3Ky5tb8CNlRlOj+4E1ASqlW7H29bm
         E4ChMlqG3Ccpp8C89NZe/ro2dDVr4dFaxiiRoFUXu4cxXMekelcar/H+BSiM2XHe+D99
         auAHQuQA2I8N4zme/mk3/iUx6T175nOnlLmtzgpyHcQNOhXSDczo2U8o9p5pH2xcZ0gi
         pyEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895785; x=1797500585;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1RVQdEStNAemUNey1nxoyPdBjaOWWluVCWOtBqRPOk=;
        b=l8nkwUd0up5xI7VYiCBsm9rSE0mSPNCd2nDNcHaG9Mfi2FE7YPrI651mpwJrHeCoH9
         q2PHyS85tz6J+gu1XkTpdK9VRQCjCINJP+oOB4QK6HU/tXTbfTAeSibwlS9anYhGc1ZI
         6ZQWv02PdHvEywGFoWkQwiOJzPXbDMtlH3bJPYx5ltseAif+xz/yKVgn5jtdshmq5hgj
         dDagpunES/nO08JBHqMpRC9VtciUgvMiesSnNT4pujKwhdK+E6fzc+1Zw6d1V+3XXqvE
         yko+jFlWExrcNzf9HlTsc4NLDpUtsNFfPtrFFF+s2cw+cfU4PqJw54pCVeJ/As83E4xg
         m68Q==
X-Gm-Message-State: AB4q+uGG5WYnNkbpVUYuBtYjOi6zauUHZH7xk+vfih1+k6jON0gIF73G
	mWaQyKVIiPLLzu0hREVmkDwSGKrB5yKMR/58OD4OSzM8P3t1K8YpEy3SO4TtJ7RaEZI=
X-Gm-Gg: AZFdTZdKL7+K+wGt/RCwlSYV1dp//4GYLbEVI2n/MGJHpzbLs2+TljnUIpWvFUDoSyW
	VcUePHEMjxqXcMWFacDNnsYc4CVa1CJSnD4jGfVWAVhtDtUbNSUim6JI3KOVDWRPvJ67LZrK82D
	hy5Mnl0cnKYb+jgX7hC3kkMVzN8IPMyz1S8N7QA3lLYmh3E00r4yijhEKm0JespFj+VyUPDPJKW
	mqds+2FIVl+SwgPH4Up38293v4Xi6j2yLRnCqPPGAOw9DHiP+9ccu0j1Jp0G88CmnLKd58/ylGp
	w33yDlgu77Qb8VAVbIFVOu7OdP1SICPOeztG7n2rE/HioCux+RPy9hp5fFBGBzG94jsZF5jBF8n
	iPRoORaoHNtc4Vsg6klUJI+K66ZL69wPJ2HU8pfQTuOzJK8ZN8hujgCYGJnu6FWQEe/hkS2s+8F
	PDyxx2UEnQS1pr1FYQfFQfr3aFY2mvXfUjj2nq81SrwjqWgEXlKd6jO0rqwDn08eZV5c6WOBprn
	CBTx3YzJS+YWRujzyzgEyI9lo1hdcyUP42mV+lW2PPABbXyHDKJyrfTvsxKuhfs4sJ2JgOiwPv+
	DaaVYwuJD6SJfL+YcgIRpnVWxnDhJautIdK65+N0Asg8aZ9iNLkbPcv6zA73fcdMXgFt7A==
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e045b74f20mr7394724f8f.15.1796895784807;
        Thu, 10 Dec 2026 01:43:04 -0800 (PST)
Received: from ?IPV6:2001:a61:139f:7d01:401d:742:6d71:beab? ([2001:a61:139f:7d01:401d:742:6d71:beab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm11279314f8f.25.2026.12.10.01.43.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:43:04 -0800 (PST)
Message-ID: <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
Date: Thu, 10 Dec 2026 10:43:03 +0100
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
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
To: Andrew Hunter <andrew@hunter.camera>, Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org, linux-scsi@vger.kernel.org
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09.12.26 21:58, Andrew Hunter wrote:
> Hi Oliver,
> 
> The ProGrade PG05 CFexpress Type B reader (ATECH, 11b0:a019) hangs
> repeatedly in UAS mode during sustained reads. Roughly every 35-40
> seconds a single 512 KiB READ(10) never completes, hits the 30 s SCSI
> timeout, and is recovered by a device reset. Transfers stall for ~30 s
> each time.
> 
> For disclosure, debugging and preparing this report was assisted by Claude Opus 5.5.

Thank you,

before we swing the big axe, could you please test the quirk
introduced in this patch:
https://lore.kernel.org/linux-usb/20261009081225.304319-2-luca.cecchi.info@gmail.com/

	Regards
		Oliver

