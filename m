Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046809;
	b=2B36UvdR12cBtp/rOVKSxnv+3QTFiCIReT1DbX1ZMke+gBQClFOu9fXLDM/x59sdmHbN
	 E8GBjKWQcY98pFV5ZKzDPdMth2fEYOS7lK9DAnwIX2JN0imZGE3PMYpsPzeOjs0JNTAF+
	 yDtmHj0ETCHj+0HRIbG/cBwMgQNmzm9JZtEtvuZic+m61KjfCGZTFWM7I8QA3Z/4hMYGQ
	 BNx6xQjYBGadxbA9dRv/2eJ0yWuDw4eNevURPX6P7iLhUATltQRMQsKfiAwmP/BDLyhWs
	 R049lY2xv+yr86aijy264+fTuHveSVIAFdilQunciu0E4UCBehETJo38WgzvMdAx/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pQAEHkmzZ+w4+eeIRg2esZkSDbw1vLyddfNwYLBpfcY=;
	b=y4IRyhfUvOjAJWW4X1D9OjfnpM85iYxYGLN65PFhjkEmiHXCcQZNG/OR0osF0aaNL0X6
	 xODIYoaTO1ManSezRlxgAl6NoYQiXpX7Wi9jh1HNCPlchGjhAIt2ge36xws6vgolgx+LZ
	 F4ejEs67x2onKIxd85YHd1Ro/VPaWK+AQO2BC6jMTLuZrXpEDJP6HR+A6/JYtp/8e8Tuq
	 9HhOXFtC6tI+Fzcv3/vfnlzoS63wg0VlybtKLLEIgvZoLPDQkJc1r907gOpYuCD4KJEEm
	 FuyJHM8sGR2HMd38fC0ZhQbtZcCOod20k4/7RipnIh2Kv0WaznesBFZFM+hZACjkzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R60cUlY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCB8606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R60cUlY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA6281F01562;
	Sat, 12 Dec 2026 03:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046808;
	bh=pQAEHkmzZ+w4+eeIRg2esZkSDbw1vLyddfNwYLBpfcY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R60cUlY/AZ+VIgDLkpLpwQzwJfZOm9xsdpBm3Qody/prDFidzz3L5CUcTm1EC5jRJ
	 9kwlyKis86Q2IPFNHP+oPtgLXArxTiepSor6waM2vM5ItKUz16JdlmfKDSAPEwhdVu
	 +L67naqegR91/WphMKimIQHP9JoPspveiv5lJ34EypnNkbiWE8kDtP0BhmryHT+//C
	 VHoeE8vjtJd8+51mimDitWSNWhWTXPuzAVDJD83I43WLXxlo63uBLzLOWBhEf6sJ3h
	 clka8j50u6TVYnDzVD2I5KOHZl95KSFJrd63vAmuezTsgNobrvbBf2z95ISMb6HfD3
	 kjsy2HICxrM8w==
Message-ID: <sashiko-outbox-264945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tipd: disable polling on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
References: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 03:40:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: tipd: probe still queues wq_poll on stale
  connect() error
--

commit c0da45bfdab51f32d9e0155017b2d42f183e838f
Author: Lingfei Cheng <chenglingfei@foxmail.com>

usb: typec: tipd: disable polling on probe failure

This commit calls disable_delayed_work_sync() on tps->wq_poll when
tps6598x_probe() takes the error path in polling mode, preventing
tps6598x_poll_work() from running after probe teardown.

> diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
> index 3b739f50c922f..f60c45dfaab8c 100644
> --- a/drivers/usb/typec/tipd/core.c
> +++ b/drivers/usb/typec/tipd/core.c
> @@ -1913,8 +1913,11 @@ static int tps6598x_probe(struct i2c_client *clien=
t)
>  				   msecs_to_jiffies(POLL_INTERVAL));
>  	}
> =20
> -	if (ret)
> +	if (ret) {
> +		if (!client->irq)
> +			disable_delayed_work_sync(&tps->wq_poll);
>  		goto err_disconnect;
> +	}

[Severity: Medium]
Does polling mode still queue tps->wq_poll and abort probe on a stale
ret from tps->data->connect()?

When tps->data->connect() fails, IRQ mode overwrites ret via
devm_request_threaded_irq() and succeeds, matching the behavior before
0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts
status").

Polling mode leaves ret untouched, so it queues tps->wq_poll,
immediately cancels it, and fails probe, leaving the Type-C port
unusable.  If preempted for POLL_INTERVAL first, tps6598x_poll_work()
can also run irq_handler and clear interrupt registers on failure.

Moving if (ret) goto err_disconnect inside if (client->irq) would keep
polling mode consistent with IRQ mode and avoid starting tps->wq_poll
on a stale error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_119A4E88282=
1361B0F445CC8CF386407D806@qq.com?part=3D1
