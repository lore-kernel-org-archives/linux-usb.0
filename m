Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466795;
	b=b2u6D6S0FHay0opfxwdnS02b08gK5Pm/E3PSPwQOsd6BoD1ORqLbYiNcN1z0y1uJVgZH
	 6MViyYcgzijr/BDiS9jRlxFtY05es7o28IXbtegaNxTXSyWuDgqSosyN8m7/lu/PkNHLn
	 wPw/R11/ao96AFzuP10feGD67vtZkQ6KIGVz6r41wkf2cxe2bQN1NtnVHkhRIj89gtbmV
	 sVKHavMjahtsGQEJXDOSFCfky7tD6wjtuyJoIDwtjsYlN1EyWY4f3H9Gvk3bqfLzaEr1b
	 yjSM+EmfhE+l3ab43yjeGFFXi6xCBhTe/CPFu/UHXK5uXixB5jzgW88VpNzd99LlhPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
	b=NuxHmKbU724OexK7vNynhDGA/z9kNPHi9GFYt/v8FuWYaN2RzxRZ9L1v2ewpd+LwgNiU
	 fc8Rnb/aVLKZdqlNZGJHqeuj/MtIglpzh2QK5fF5x0EyMPzYqe7TROofExH5aJbTF1APS
	 QBh/YbAUD0fBZ6es3JtU8HrTgeVfV69SeS+15jarD/5Tv613wi7inkDJc8NYN3NdWX2yY
	 kex+oVJkHuBppTZ3VxmYW9+9n24LsnrU9WKYC0Vk2XHquo2JrdTGcxeudLVf47DqOw8FL
	 R9e9JDdB0TXG/2X9tCrGlwFmM78eEHEnr7sYcERyVsnZnONRepTemDZDrUlt2Z8rFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACEE606A321
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACEE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso97231f8f.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466793; x=1798071593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=F5w1mabAzd2rFcBMHwDCvsTqIOZKgtip6hqqh3njmFrhluDShk9IydcoOgtmLBsfzp
         dIUilpbqC0f3EMuWy2WPu0mdo1VKQ46vliPZyenFrGov1dfGqTGAjCP4ic1bB8dHP7yV
         UV5+MEMvbwDxrezNoI3V+4njFCiIrKmtFDNOUrft1kSwUiP6liPtdDYcULScrAd4MhGC
         ithYMMxUBR0r/NuI9lXCZ45eSolxnt0MCAVxoz6nYC2K1MrMrFxdr/KzVrP6KQGk+jJ1
         7GWIosvMx8dKbQJHdoQJkVAIa2LiJYsS73TnO/eL9MKGfzqOFxq5dPpefET0HLFAespg
         O0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466793; x=1798071593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=jm9FsgVm+kYLBXN1idgamrAVd3Td7BTv4Ks6m/4z0visSBnh4cmocS75o2IzByl2/t
         nuE8cdYKojiF6Jb2Zg5xeePXZQ30M8OQ1S9QEXjb2c8gz6pfpplwI6/E/zktk/Tx/A2y
         dsazVUcqyuiUOJ+vIkUca3g4H5WTi5Mc1cJ+ulqemxXNbRxldz2bhp0qJwL2j4imfBBj
         wsBGnoWZTN2jCGcOYrkNkQJpSx3s+1rbpgq26l5gOAKVa1LO9K6AcUnOBT43OahedT/A
         CeRHJFphJvUuVZgoUGfZJ9+zgmXAn60DT6AnxREIzeQpKAxZDMAJXLP681+ClSOLsJ78
         fPBA==
X-Forwarded-Encrypted: i=1; AL+hErEKRVUem3D3VPbDWe2D1Ccwn8ugvhnzDyQJJBnEoPH2kzJvEbE+pRALvX1gFRgu1GS31b7Di20ArE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/r+9ABsQpatS8cZGPPHKdXIMWDFqV1x2sVatacmSuycXQIDkL
	9W4w67FM8H7N4C6UVfdHOzcAWfJEadFvVeObLaRC/2qqu/38TxXyw445
X-Gm-Gg: AZFdTZf1NkRwM9IP0IiXhMT3Q821mNL3Rotrm4iMpY9U+4sgXLBkNFLieVrY2qOkFXR
	cG7mZHeEVf28pmnOZoKGcA5XpgsQXUDcw0l9cJcQBrEJxuYJZUGhHuufc2HwOUBrFpp9D+rXGFr
	0P/rqIVMOE+/8A/BAQCf3nqFUJI9HK5i/0tQpYTx/JPuTSnUBPJztVxEvy/r5pGqVf/kcg/wDI0
	QAh/R3l5mbtRQj4sxn5Jppi0uZ5H2FvzoJBZHkwehRiOUwWrWCUqpz8rgcjkC5iam/apDVe7plQ
	9/lRWEKU4uzRnOrm7j80neLx5/dlP/yIcTtwrTdoCWYLhlZTYDiLF4H2E7WejjHNofCMveqDiJm
	PGg2QeqZDtexGQvaLIF9JPHAwfqBmRDIKsQDM3U4DmDSHnM7PeVX8NciBddhR25IvOl8kVtCqIW
	F3M5SQbqenDY/9zTAzGGwS4axdr9LGjKcPpD+l7oK/AyLkID9vGWCgVti3i9RSsUjEA6miLRSZK
	tvMwWir55lFRgqe8FQRcshntX8VR9lKl/O0/K3m710G0Okh12TX4PmLU/2QAEsCSHNU0tmT1S/M
	On/nhEM00VMAiYflViQ0CBllfZ6Eau6b1kS8K6lo7vN3aG5aDjZbwGdlikuO0xhBAKKALW7e+++
	BLxmySL4dkpjjWOsoIZJo6wWJjc3OhskI3F5iFpUo5Z2ZVXNbWA==
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr191359f8f.25.1797466793042;
        Wed, 16 Dec 2026 16:19:53 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm10116178f8f.14.2026.12.16.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:19:52 -0800 (PST)
Message-ID: <0dd77aad62380f13239d4fd8b0b09d0d588c2187.camel@gmail.com>
Subject: Re: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin
	 <umer.uddin@mentallysanemainliners.org>, linux-usb@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org
Date: Thu, 17 Dec 2026 01:19:51 +0100
In-Reply-To: <20261217000926.2255516-1-virag.david003@gmail.com>
References: <20261217000926.2255516-1-virag.david003@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 01:09 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse
> the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
>=20
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> This patch is split from a set consisting of DWC3, PHY, and DT
> patches
> to support USB on the Exynos7885 SoC [1].
>=20
> [1]
> https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.=
david003@gmail.com/T/
>=20
> Changes in v2:
> =C2=A0- Use samsung,exynos850-dwusb3 fallback compatible
>=20
> Changes in v3:
> =C2=A0- Use an enum with the exynos990 entry to keep the exynos850-
> compatible
> =C2=A0=C2=A0 entries together and keep code clean.
>=20
> Changes in v4:
> =C2=A0- Split DWC3 patch out of the set
> =C2=A0- Add Reviewed-by tag
>=20
> =C2=A0Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3
> +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml
> index 8af0143c3e47..f62e3ed82257 100644
> --- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> @@ -24,6 +24,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos8890-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos7-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos7885-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos850-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos990-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos850-dwusb3

I seem to have accidentally sent an older version of the patch with the
new commit message/changelog. Apologies for the noise, I am sending v5
to fix it!
