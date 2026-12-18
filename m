Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797615329;
	b=qEk4VrTLjSouXC7iQqBVKtGmh7dc3AkKttJRZRkvItsl2zBt8SXYV++/2t81QYFRj7Ch
	 XgS2/SOL9uu+9GJSCP8w84LBGq9tk/5Q4BNSYhAXt5EXjs5vYRhSmYKT77wRbzITSbtCK
	 OfL0iLL9z6d5VI5/VTGIfsl2RZM30Vx25xzpNOPJ81i00D5hiTz8bDhi1TKAnWvsrB2sm
	 6fSy9lnlcYTzmVAxGDlmDscOwJ876iCA52jng+8//IJui/NiJRupJGnDKjDFD62XjmgRM
	 SefPf4b0Mu9lz5jta1MO/YzrCYQiYyxGVcwcw9EYlS7mDzhL6vVNjhmspbiTaQuqWpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
	b=bv/YmTz9CPf78VdutqNYjbj33UghD9K23SMWPvRUtwX3ubX6nOHBoUOK4M8+fES/FBOQ
	 mt4TSq67ZxsMA5nTQU4X8kyMmo3TlCzu5W8u9qo1NOPwe/Hw4ytpoS3dwzK+qMkpJ6ZvZ
	 ECF/NWROUM4lUZfT3T7J8mztq5Y7fmyz9vYNm0HeaCN2ubxnq7zOjYVoWDYDIRBoTDSxz
	 HIPvKdSGPNrGtYA8RaVV4jYLznIPwBZRmts6aN0CGldrC+64dbJ1uSRksWH1OhOixH0Sx
	 fV3Q3fur1B4r0bXr07Sr0vygO2MgZLvr0kgWHfW6FgSwcoo7KxyPSeZUIOePotqrw5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMgFUM26;
	arc=fail smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A66C606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 17:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A66C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YMgFUM26
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so2866611fa.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:35:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615327; cv=none;
        d=google.com; s=arc-20260327;
        b=inNiIO+aqcvi83EmZGImx0OYbAH/S9W7u3U32xHtRAwUny9ePDBx4TNwdchagW6Tnz
         08Fy/XfO0bxchc4b9AYW+yBo7i3ohLH4BrfZ2uOBVbViGV2Wm9ScVWGIY6JmZMaxrse+
         OO/GI6+qU4PGJNpmdOMV5rreytXwpo7VnKSxftjzOtnfDfJoyemZKnJNAipZzNZWCw8W
         rCIeyuvJnU1KHQGaIOdHRln8/RxwmNvD3ESrvf80MtgmaP2TFPH42IKQFghk1puiXpNI
         AlwoFu5xmCMwYgBKiR1LYt+zdwlJBrwJvvf47d5bc5HJ05AgYGWVJ2E4PXdKVmFVcQCm
         2MBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        fh=oVDwU0fGP3HO75aAIHYA0aIz1CXZiy6GVdNbO0xATp0=;
        b=VHgyCtW1zIs7n5GcTifABqKC/+yD22rSyait/hVyqkDs9D8+epX70UtxABD2g9nMru
         F76muAddV47INkd3qxkVH8oYK4T8Zs/1tQ7edDJdi4M/L2bK+dcrhT1Krca3rKJveBFd
         ehdx/3b+Q2fhuhremZ/l3jcdujfSwg48r8kA5Obx9Xui3eu/0VfLRJznTKkbXpvTxtWT
         SGpiIBr29/K5gvBb/2iVK8TxEajsl5niquu4H4sySatrYL6101l/eCk7HdTlYVCQOh17
         PgiqQariTMfWqJ8dd7Zzaic3GFFvlerOdVRB3Q4ldXdKZkzddWHRAf91nRdLJd1OkUxg
         y0aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615327; x=1798220127; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        b=YMgFUM26+6PTxkNyLSSFtuhd8VShPId+0NVkH3K0F2k1t18CUaPw5sB+dmpmxtfeWe
         f+xxLsbCO9T5I5TSZAMPTIJ0uJMUzNye9YavY9Dw3kwhqIdZB32AaZg/fLhC0aBh/3jf
         86X/g0Hw1cKcOAvJd4S3UaL/6JeBJOtbJ3GJYBrRtT8FCVDomeBhfK2aCtBLglvks/jm
         z1OLcEs29rUo2Z9F5Dmfr59u84FeEt2eZHGCtEESVUyItyEjk9840cDfdsKCSTKGzLY6
         IjaqOd6oRjVz7ZxRQH2BqjruV/4a4xiW4Fl4EZdgYNLuiLhYEG+HQ558DWQr8Mm5xx0x
         H9VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615327; x=1798220127;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0dsW1GeqxxDSso1CnwznTg9zckBCFEs1sq/Q0bh9L4w=;
        b=0CKnjXJsXym/FE+8Ok/gidePk452892EN6Tt3EfqddMt9mjHLKYje1JatF4wxE/6Xx
         MqOKvXvG5dAtFGqoSFhS8xcSpLz5ipexzUJMsMzmM33HQ/9JNWZpwywXSFNKK9N2hF04
         wIaGFYoRE3C3Gu8o8lflkXABN2tkDelKuyQDVENIEk8DSOltspe1kaZUb7MeLzzQ3vb3
         3gs4Qyzmxf51YAIJKhYEdHEOZvgNxtu29vaCwzmpZ8VkbXV6YEqWjQpCc1f6hJHGItl7
         WjN6tNleLJzsExd5MpZrh5si7sAYrONsGxCgnO1MFornn1JLLzVlneBeFU0ujxXjQBKi
         brBQ==
X-Forwarded-Encrypted: i=1; AL+hErGwAreF0Z9jBLpxuz2fySAViZgt/yg6JUZlbOw30VyjaEYwusJBAgP037bi06shjj99SdISk/ERUjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbWwi7KVeQNfxDv4j5SiuhQ/Jaekfrohv0C8KJcfqwj7cBVwrm
	mJ5vnmmwMHFVsVeuUGozd5IEkIcNDuAnmLu0gwMh9FFw13hT6MtRJvUHv/6VEFnU143eTZ9pD6I
	MA4bY5L05h48Ppvwb31X04pHo1ZGinB8=
X-Gm-Gg: AZFdTZfBLFbbdw0+z2Kd+Ozr8rKAks8pebPzt7bsrSmE9vZhQCw4duG3YukFOdGdRsq
	DLq5A61K2kTUiuhCjYhHTviReqX/2HfWzMpxq3M2VfNmj6/rHTtoP+ITEKHB/3WPPXDPg7X+RPR
	CUNNtfSkzDjvhxoo5NjjDOUe9o9yaApxi//zBayPAG5Lz8cXILbNbs/oWB8I8VHQCTZfAHKNcFr
	E34CiXfEKRgd43sk0PEK8wm0GGyGzeGXkWUIJ2ml7jn+OdoqJEPsuniseeiNyllcA/LZfieD3s9
	Dak9i4p6aQRppbtC5b0M32FALvOEoPHPr2G+mjKttUeCMM3xNgz7zfY1gpWet1U/OowlWzNupXf
	vSRE7mvNlgV90kG4zJv1txcAH69ID4PcY0L1sd/r2ygpza/hb7cj5EXBfgrG6HtOL8Tc8dpPWSf
	a4C7xiB45D36y1ML/2Ch0qgTwc4dGFozwS5inbS9kDiw==
X-Received: by 2002:a05:6512:3a94:b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c55ad94ba8mr1797502e87.2.1797615327315; Fri, 18 Dec 2026
 09:35:27 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207060320.56248-1-chenyou910331@gmail.com> <ayHiqiWa-ruEQOgZ@vbox>
In-Reply-To: <ayHiqiWa-ruEQOgZ@vbox>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Sat, 19 Dec 2026 01:35:15 +0800
X-Gm-Features: Aa3M54oAyQlGTFQ7F5sQjnT_N-wrYspF_HH3AXz5iRukSYeYSHQj5SSs5_tcTuo
Message-ID: <CAKspUhKNGUeKeOESnBojwkn35FMd4BizZCWuzU=j4a7QihBfkA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is used
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "inochiama@gmail.com" <inochiama@gmail.com>, 
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026, Thinh Nguyen wrote:
> No, but please address Sashiko's review (only skip for USB_DR_MODE_OTG),
> and let's wait for Inochi's series to land first.

Thanks for checking. In v3 I will only skip for USB_DR_MODE_OTG and
test a host-only build as well. I will send it once Inochi's series is
applied.

Thanks,
Chen-Yu
