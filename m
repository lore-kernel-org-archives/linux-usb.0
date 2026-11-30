Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043446;
	b=jWxLFkm05JcfPtgn0oBe5gWNRLk3lXJMr5Z37EV3j/CnxNAS8ijF6byGEd2qQzc4itEd
	 pwEBOrVpiR72z28VPPG4maKJr/ws9GKZ7ThXg8wfRGwVUyo3mPiWk+zQYWFxDK4ZDItLe
	 Po+MnSyQ0Gej8QzjLo5Y6nrMKzI5BZ40wi66fiDxVkSwzvHjAMSh+YUOwZr3EbF2rPyal
	 8air34ah1ISaZAI9mAhWR6G9uy1mNHmJIBEvYGrKZGLhIgLGrvfZabUF8srD81nkzpo78
	 CTeZo/Utww0DcJFRRRnOrREHmuMztyIGnEiddZjvvBGeoMa2xQo4blZK5YaBlBvgMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=G7O6qz2B+GPtKeJziEzA3evA8ibVS0yU2nMdJysIQb4=;
	b=aXgoDfwtXm94dADkDDPbYSjEQ0o9YHWW5AEGE59/AyDiupjfSYq6efpVh+CfDx92BA04
	 7Y3BzNek6NlKYg1H9C8WyXm4H1DY/TAxPIBdRBY4fslH2Ai3pCzqSCq9ZS88OqcrkzZoo
	 5Ue05reAIrrd/UCe0X0g2vzVCMAmTKIePZKf+3L+R7Ox2c/t5ZMN0aJLv7y4RfdggiaLk
	 ZS5UVf7J6zKA0DHaEJiT4UpuM++fuLKvUpMFr0DqkGsDUMi0EImqiD/spy10rdtCU5PWS
	 vS9LuUGyui0BCwaklBhDagNlTedbvcGfiylB3kqPgKJxDdpvyJgBOTNSpKIt9zPiZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UVO4tHgl;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371DB606A690
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371DB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UVO4tHgl
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so133034545e9.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 04:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043445; x=1796648245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7O6qz2B+GPtKeJziEzA3evA8ibVS0yU2nMdJysIQb4=;
        b=UVO4tHglkJYFzzBIVyQY6Y2v0uVW40TPar7SrLrVsVfqt5reRpcHWg6ubjLnAlhOo6
         daMXRel+oji164zQeZEwqkyYwJ7wdpE1/+Ht5+OduPQsoW8cDIzGZaBry64JZwhy9fTT
         wqJWeFmNW88JSWhUt/3UL+XRy+j6KA5d0uo14N4PAWcN7Pfikppk0nId5PgVxI38Qgqj
         lIr3Yu5+YoWsw0JsHxehegKv85/qHL401BCXQjNuk4tvHFL48fc2r9oZfKDh4pO4/LQE
         Y/C/MOK0TSPH1Qg3i+qacqTaDFUWS1F7yLZrcYDDIeQR1i/s3mQv2Wbcka3+uFw1Nz+F
         2toA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043445; x=1796648245;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7O6qz2B+GPtKeJziEzA3evA8ibVS0yU2nMdJysIQb4=;
        b=O4huwLUOOQ80zzbhYR0oIqYHOohLudk9/ArcRoazGb1YskxVAm1FRbzkKy1owu+TXe
         O+OqznW07OdQ5wggNYRkgyauKWD0j5UFszQk43b3mG3YaPSHG10Eap6b8NDj3RzCd7gY
         fFsyVKeaXS4vNDqraY11VWDEa+hmG2EsttkCuRRejnimjrtbX97C+6u21X48p5+a8sbh
         PTaiY/7dOsqK3aq7TsJFT963d6DgnQFFlEZH+SWasiFxOXOrW4gzyVMvbNlLxCU7NiRl
         m6ccv6BENZc15VyMVJMkfuQvwODxmJxh9cihl1DHtYkaOX/oT+VgKM+RXaq1dqjwnb3l
         FrOg==
X-Forwarded-Encrypted: i=1; AL+hErGTkW8+X+UxZbgUdi095S9AKdOlKRSEb02xGWaN2xqGAOrfDkGPo1cxEOL9ItFz1i/CE7KTrdGQZOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5hc0oKbenAxar+Kcu1L+PnhNS2jaxnAu10qSThf7x/VOXFKan
	R9sv87uWhwrMFWdOWNJn/L1F41S6Hgvkqd9GoI1jgknHVMn4uzBcDW/A/Yq8aT3V17U=
X-Gm-Gg: AZFdTZdjNyxhdKTLiyZKqvq7YfAEEgONP8nZ+EjowbeGHnh3oFTAMD080fxubtfRi3d
	XZANy2cY3T+WoK03ckT1I+3ThuRa4fXvpEMOa33+BOLQr3PbKS4iHyG0oBT1m/s0hLJrh4diYvo
	eqTQzOXSikYOGhzhqynHOGc7jDWGldDIMbubM3yhALQMXYn0PkxeLh35NRx6+h3k2pMIkXFIJ3l
	b+dVnAUHldlVTy7DjST46GjHY51Vg18pIamQx1QAC/KQmUDsdOR5yOPDRnSn2mOxQto6i591JHu
	rnynykalNvulfhx/9KqUQ7eHXSY/cq5ZZ4uapFHCGIbNtBVIKK84VfFz1yacvl/HSVd0oXM7MUO
	bMm7C0gQg7rKn9HNLGpayAFsq9oTK4K+Q/JsXcBvGWjAGNcxOytTE+RBp3s9tHd4JSYYGSXbw6t
	lBCqfRf3wAdeXRghG5C4OwNtCB5puou4SYVkiEmlklKvHWEVDf2u2mF/cK5JzidwYA9vJ+P6s4H
	FOynFIG1bO+zJ8I+v3FKgfMiqaBLq4oWwZnZkzM8BFwo77uRI9vU1agmvaGKX/TcaAB+4CfTKiR
	0Qs9YKaSQZcVMnsbvvaGFMjoqGGdb5SzrY6nhKLbIi4=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr714235495e9.15.1796043444653;
        Mon, 30 Nov 2026 04:57:24 -0800 (PST)
Received: from [192.168.0.167] ([109.78.87.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm921488755e9.10.2026.11.30.04.57.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:57:24 -0800 (PST)
Message-ID: <a2cc4fe3-ae83-4f77-8f28-e38a4ec66417@linaro.org>
Date: Mon, 30 Nov 2026 12:57:23 +0000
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
Subject: Re: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: switch to SNK_ONLY
 before DISABLE when disabling port
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Guenter Roeck <linux@roeck-us.net>,
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-3-6fede9a69f6f@linaro.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261125-topic-tcpm-qcom-fixes-v2-3-6fede9a69f6f@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 25/11/2026 11:04, Neil Armstrong wrote:
> Disabling it straight from DRP mode can trigger an over-voltage fault on
> the VBUS boost, so switch it first to sink only mode for 2ms, then present
> neither Rp nor Rd, so a connected partner detects a detach in a safe way.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index 710acdb9689b..f125ac722e8b 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -705,6 +705,16 @@ static void qcom_pmic_typec_port_disable(struct pmic_typec *tcpm)
>   {
>   	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
>   
> +	/*
> +	 * Disabling the Type-C block straight from DRP mode can trigger
> +	 * a VBUS boost over-voltage fault, so go through sink only mode first.
> +	 */
> +	regmap_write(pmic_typec_port->regmap,
> +		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
> +		     EN_SNK_ONLY);
> +
> +	usleep_range(2000, 3000);
> +
>   	/* Present neither Rp nor Rd, so a connected partner detects a detach */
>   	regmap_write(pmic_typec_port->regmap,
>   		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
> 

Needs a Fixes:

Then add

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
