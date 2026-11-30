Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026430;
	b=xUmTB4wvv1tzspyI84RJkRi8QzZkBeOSttgJXZW1M+8HYn/bAT+mtNkcLNCCceIFDdCN
	 Ohxp2SEAU2zAV0pYxzWZrl+87fqLB8Qm1BZMERMf/cRCbWYaUsjLMhgoDKxGSXwPEFShq
	 bmsn0Rle1R+tDWbQTRsSkJSXYEOTUmmkTsjX294MrOJdB+hn1WfNGW3ktfgIcPzoN9jGK
	 EdUzafR4Z11A5CIm1tNg4mZX+42Uzy3Rzy4Dp0PrpKe83hUzJ4s6iA54Zeuasln3yB4Vc
	 R6bAPwh7veI6B0uAbO9btpF1gMIrb7j2up9atVbpd024Ak8XW5bMAgsWwdBvG3ZVPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026430;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 User-Agent:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Ba5B8Azccs2p/ptVGPLNWWllwvjL5gHgdyZjjBF8pzY=;
	b=1kIXGsWZbWCHWHxo/Lcg66uARS2dLdeS2fMgpG5kuv5eRVNBui3u8Y/H+EJb+555eVnX
	 klOg/KYltbt9ThHM4wNptMpoMI7E3HS4nAHbTAewq8Z54QVrx9TnvPkemIo3R8W4OCf0M
	 L2/Htqp8tl27bWdNpo44OXWe4OEnDMa8/AU9BFNXn2KaBcRnpdwZ9+r8tI6bSShnmIg14
	 FtDrgjqUOSiF0rO2+vaYJtVuohAGxSq1YgvrQB1HbMbEF7pDWoXBcd/kPgsuw321L4Rc7
	 0/yviekEc4PXWxNftA4S1z+2RdtDDoOBF0kF3NOWZDEfeCka1nyB3BHVAA+F1JvrjwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zUOsfShg;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387D0606A320;
	Mon, 30 Nov 2026 08:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387D0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zUOsfShg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 756F54E41808;
	Mon, 30 Nov 2026 08:13:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4AB036007C;
	Mon, 30 Nov 2026 08:13:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D105111EA007D;
	Mon, 30 Nov 2026 09:13:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796026427; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ba5B8Azccs2p/ptVGPLNWWllwvjL5gHgdyZjjBF8pzY=;
	b=zUOsfShgI2klTyjqZ5EBpT6pOR/Z2P9N5nWwuHBFhFFAPbNzbiHIp1McZI8BY8UFdhTw0o
	OtpPc+EXTOeMWyTCN0ymtFp8iMdCIqqUAloZh6+WMDofa4Jtv6UVWKVUkBCzyaeiN0Mug2
	jd4sfv+1l709Ax9P73GqelPXmspiH5AUe9gOvKiy5TV8ZMgOap3zqRbcY2VfrJZdh0W4LF
	U89acJQFYi/3PmuacbnmCFNVJL3PLiDUDrs13l5KwtrrwTiY/LLNyuVIkHcu1adq1uSMfw
	j+1MV0XhjmIVKJtmIV9BzrjuDTrRgc106BNkC9lTmt/12JYOfBdek/2TfIcQPA==
From: Romain Gantois <romain.gantois@bootlin.com>
To: Ajit Singh <blfizzyy@gmail.com>
Cc: romain.gantois@bootlin.com,
	gregkh@linuxfoundation.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	heikki.krogerus@linux.intel.com,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: usb: ti,tusb1046: Document no-hpd
Date: Mon, 30 Nov 2026 09:13:36 +0100
Message-ID: <20261130081336.5962-1-romain.gantois@bootlin.com>
In-Reply-To: <20261127132449.89081-2-blfizzyy@gmail.com>
References: <20261127132449.89081-1-blfizzyy@gmail.com> <20261127132449.89081-2-blfizzyy@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: koshi/0.3.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 27 Nov 2026 18:54:48 +0530, Ajit Singh <blfizzyy@gmail.com> wrote:
> Describe boards where the TUSB1046 HPD_IN pin is not connected to a
> usable HPD signal.
> 
> Signed-off-by: Ajit Singh <blfizzyy@gmail.com>
> ---
>  Documentation/devicetree/bindings/usb/ti,tusb1046.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml b/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml
> index e1501ea6b50b..8d09c98ecd42 100644
> --- a/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml
> +++ b/Documentation/devicetree/bindings/usb/ti,tusb1046.yaml
> @@ -20,6 +20,11 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  no-hpd:
> +    type: boolean
> +    description:
> +      The HPD_IN pin is not connected to a usable HPD signal.
> +
>  required:
>    - compatible
>    - reg
> -- 
> 2.50.1 (Apple Git-155)

Reviewed-by: Romain Gantois <romain.gantois@bootlin.com>
