Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691731;
	b=gZLMOEwlAa/TIrvNN0gxnA3GfYyCkmuyAwwR+aLc2CEyIpfGDdlZUAShd6xyDPqhLfXn
	 pldtAme1WFfpDMZW49E2NVCC9PLq1WDsdNjN0hw/FTZDxJektINwZHVQiF7wrCKcVA0rW
	 yy/XPKzX2cyAWeLDXv2LVbn0ys9w1yrbx0cot3ksjhZzreHQ8nIL7tP5Sm8gM/d79l512
	 FrSVRwFxs7vIu2k1g00en/2PT3PZ0zssUMjg3CQMwpmYkhW4gcqkdcMpg6GmVYwJV+6d8
	 7pfR0XxVOBKrAZ5eR3ILIxxMe5lI9fcpOWW2x0iXzQbsAx1/MOafyv9N5v8rAzL0/8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MIJyl1XUAjpozzan9qALjTeHbfPGnV4eca+23aJE6ng=;
	b=ivkMSE5O7jQnHkgIN7CNSnhPRAbp+p/NLR+SEpYWIff0AGyNbHGjPFxrUkMOf5ho2/Oa
	 cLovA4ffsYmUCmw+eeFurljtxUBJec/980uRS9MLsntqyntL3pOJdEnfzvwhmwWzSjleL
	 cBu8yrz9KpCcYk+OOgImqYLP3BzXu9oJY1OtKYpaEoNYdzU04c5c1H59HziboLTGV4xCt
	 edjlbNuK2UBbzQnMoQ13zui3OAsUiJ1Z40rpnCoHjRPkrk39vfbyor4gz1SO0e5cz7nml
	 KXxXjy48IELer463vlDXGxJu1CtKunse2q/yr5B/ZUWCUu+iGh9lGuUABDbUSiaSBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYGl1NqW;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B12606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 14:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYGl1NqW
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1091373f8f.3
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691729; x=1798296529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MIJyl1XUAjpozzan9qALjTeHbfPGnV4eca+23aJE6ng=;
        b=WYGl1NqWW8HFtIydTdCfAUtWzZHUUEIy+mRRmbehZ+3NeyAXUKq3//lhSKpS0VtICw
         YpsL5II04IpTj5jM3Hy5fEqgsVKMjYk3/Sww7eHYOY8JqYUOSD3qgojuJb2t1rmuUqvj
         /UbYnRtYP+JZKJ9lqFFEGcv4gDfqtLuXr2NmxDROQsCp2LT905Qbq2hHwRdN3Eho+VPD
         mpl8Tc2d+tLT0VCQoHP1UDALN55xsHCcfE8SYwH9jnGbKH+ZSFK9XkTRirkzTVlBh7TL
         e/57xuqaJVLa+ZViPfcLA6yVmwKfamLHqFw3SM39QNoZ27hbs69YlaZaLrwYsgBlsPk3
         MVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691729; x=1798296529;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MIJyl1XUAjpozzan9qALjTeHbfPGnV4eca+23aJE6ng=;
        b=q9owkTUTVNCta9nSQ4cwASoKsk3yvu9+uqc5SXL7KUdXk2OTd0tBJGJXgPuJVSFHxE
         YctgUpU5zW8tuWZ+dQO/X463L3rHW4hh/PXkoYqxSgO9raOWbLUKlDEoKtDbbTv+mBn5
         5wxwNQTNGDDFx9aisBAk23GEJUKx3AEqbpOo1Fjwix2/k8EI+euzKWxE3Xhlk9OVAI1D
         +tynXwOQRLXXxfi1U2sSgm1nbMN1Q8UiiQnHKZkMbBUlzqMglWlb3einIXQ9dL5hsOo6
         xorkOgM1Efdrq2nu6IFT4Vuwob74l94UvrQJs4CtX0S2soPmbCeHOTZEACIJjLXdBn+C
         qBxQ==
X-Gm-Message-State: AB4q+uF6u60HOB7b/I3neIt0aodIUu5a1D0d9MIrU4glIAY+Z4Ak5drG
	PmMiZzAGhKA1Uwn1d8sBfj6jnEWZG/QcPVO2xNpTslBvhzn8gj1Jm4Nj
X-Gm-Gg: AZFdTZdT83WY7+inRT7nFufEnyqFEkLqzWe+SlD6BnZak9s2RyZ0VFYTDU+vhkxBd0Z
	fKnZh8kHvoUkquJF4smII08QNlC+fSqIp+Ge/pGB+wFtLArvxoImI5PGVHejMAEcY4sPKmRA6Ns
	wZGnXDlpCB9ll1l4wObZ8OGU/YqutCCWcjlx8sk2fdDM/b1EI+O33AZZCiadGMuEIkQPBTiRSVH
	NyjWACdVfSQzNSpF02C090/5kpsbP0hRM7vqcLTQkK/W2dYS80rNvuIVK57KFb2v8buiTXvEb3F
	pUOWaw7ZnXz0GLu+13uC/GMw4beUhazVAn/lEyaZ2LuYrCTGwgeIvfJI8iOkQVAtwhXYUKcD6oa
	mLCj6pTg2tCqboMrZc336IRxwEOxexRYQrDf9cOI4KXzroLVqaq6FNYGTeDKU/SUrb/b+bcRFR8
	rf4Ik2lG4B9g0awnli8I3OmT8lJHU74so9XGhL8GBDyNCLLpibsP7mN7sEJU9K+5Px1kpLLFwKQ
	aVU2HMnZO8Ga+9rEi/9nAimqpi5szqri7NP61z9k0lamp01bpUunzXQv306LQ2/IWvknd2BLzd7
	SGP6HSMw1/EzgV1HV6f36tQK7z8Tnfh4M8ilGswAC4kDy3/0VPugDJGEkMQNdXsm3h/g/7gd9W3
	cKJQdw4oU
X-Received: by 2002:a05:6000:2885:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4eee2b3b9d3mr3410584f8f.27.1797691729394;
        Sat, 19 Dec 2026 06:48:49 -0800 (PST)
Received: from foxbook (bgu137.neoplus.adsl.tpnet.pl. [83.28.84.137])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce828sm4804953f8f.45.2026.12.19.06.48.48
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 19 Dec 2026 06:48:49 -0800 (PST)
Date: Sat, 19 Dec 2026 15:48:57 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Christoph Krc <christoph@krc.cc>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev, Rishabh Jain
 <rishabh.jain1198@gmail.com>, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219154857.530118ba.michal.pecio@gmail.com>
In-Reply-To: <246eaa99-c150-4e05-8836-06b93bd97987@krc.cc>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
	<20261219092256.35e07fe7.michal.pecio@gmail.com>
	<ab538216-9173-46d1-ad5d-62bd7c4fe626@krc.cc>
	<20261219111408.44d0eeeb.michal.pecio@gmail.com>
	<246eaa99-c150-4e05-8836-06b93bd97987@krc.cc>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 14:15:01 +0100 (CET), Christoph Krc wrote:
> here is 'lsusb -v' of the camera:

Great, thank you.

This does look like the familiar bug: modes which can be realized in
altsettings without "Mult" work, and those which can't don't work.
Fascinating that they fixed it, but we can bring it back by toggling
an unrelated bit.

Regards,
Michal
