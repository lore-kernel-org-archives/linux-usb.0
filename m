Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248636;
	b=Ro7o03qIk+B3US4MhwZ0tScYMPU6GmvYkumIcgDpooyNFAVyEtz5UGZdFoFx0eRuCqG6
	 h51plAC+dZBW2QLwuHqVcxzYM9oKCEQ8SPUNEhUoPxR8pjBkqsrSWrsS2ytdHFdfbrVY1
	 c7cZN/L3C/Yi1gyJKXnq0lq3Hec6yQ3vM6/+x9OE9li9sGcnAVCyaLOGJ68tQo2dvhzgt
	 lhFm6ATtle0C14AgitfvEOTPR+7F0WBQndF+e6H0fxE6UZwLVg0l1vKW/vVKqamUgQODf
	 n8oE2YJnqMsaCGSx8jRI42/4f0xSVPzm5dXqLsTGkBGfdSBncho56Zg/PRHxfR+KH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qnUD4bMh8UC6Y7EPSuri+bv0oq7pmfaP5L919+TY3j8=;
	b=vqNWDt+dW556PVPdZAIsYZWbPjZPjqOi987zjtgYhNOD5luxCtIfXeFbsbT/cnCgM/LW
	 nfpaA6r/4vsLTyOMLSKMF200T1DihesBPU2y/iM/0/29FIWQisPBb5zO7mEzPK51CR8lb
	 RA6mYgPbWP9Fuv49dgknpfbbUDcA747cWYYFc3m19Di2laRvhq7GFIEULPR+yslyEBVBb
	 JCUWUwj/339LOP3B+s4LAR9o0Jesr4tEXA7hovaefvdUeJKp07NnHXev3Szwaz+1lkH/R
	 06D310Tyhm5nvGRB33zd6d6daYb1zgomYEWNV8HrAKbOrqJUNDCf1BGpmvHGYrkizkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLBYtFoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54371606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLBYtFoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB8C1F00936;
	Mon, 14 Dec 2026 11:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248636;
	bh=qnUD4bMh8UC6Y7EPSuri+bv0oq7pmfaP5L919+TY3j8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GLBYtFoGXkBi8YOOT5lJUnUFMXtxV7qH7dYfT5MP7WBoQbSUWg8PgyKISVziZVEgH
	 +8Pw5yJb9TDuDuKcrLES0EqdEf7VSOTUbdzi9sKyUCDxo9s1x0sfGYFoJHW1VKibor
	 uMZFRfLKnxYYjgFkVvy0tgRS5hKcRbbDqpI8U7wNjXYEfNm5MlAJxCtXSmrQgKHq6m
	 JtocahWZPG8iSq/LpfP9hBi0Z9yXmRMS/DAs2dcQjC+nbrOH0vX9hMek+pJX7S72J8
	 nraG3ZzMKC5mZL2e5LNoi34v6lK9GoGNcTpWW+ZCe+i+rytPhVG3FSc/GLTJG5LAob
	 QpiDteB+ol0kQ==
Message-ID: <sashiko-outbox-268463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: typec: hd3ss3220: Clear the interrupt status
 before reading the state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-hd3ss3220-irq-v1-2-47cf854dcb42@flipper.net>
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
 <20261214-hd3ss3220-irq-v1-2-47cf854dcb42@flipper.net>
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
Date: Mon, 14 Dec 2026 11:43:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: hd3ss3220: probe race wedges falling-edge IRQ
  before request
- [Medium] usb: typec: hd3ss3220: hd3ss3220_irq() drops update and
  returns IRQ_NONE
--

commit 1dafa449b7e37cb763bdf9c4037e63f153244c77
Author: Alexey Charkov <alchark@flipper.net>

usb: typec: hd3ss3220: Clear the interrupt status before reading the state

This commit reorders hd3ss3220_irq() and hd3ss3220_probe() so that
HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS is cleared before
hd3ss3220_set_role() reads the attached state and updates the USB role
and VBUS.

> diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
> index f8204b4a9c0ba..e8b93da9f491c 100644
> --- a/drivers/usb/typec/hd3ss3220.c
> +++ b/drivers/usb/typec/hd3ss3220.c
> @@ -278,16 +278,17 @@ static irqreturn_t hd3ss3220_irq(struct hd3ss3220 *=
hd3ss3220)
>  {
>  	int err;
> =20
> -	err =3D hd3ss3220_set_role(hd3ss3220);
> -	if (err < 0)
> -		return IRQ_NONE;
> -
> +	/* Clear first, so that a change from here on asserts INT_N again */
>  	err =3D regmap_write_bits(hd3ss3220->regmap, HD3SS3220_REG_CN_STAT_CTRL,
>  				HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS,
>  				HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS);
>  	if (err < 0)
>  		return IRQ_NONE;
> =20
> +	err =3D hd3ss3220_set_role(hd3ss3220);
> +	if (err < 0)
> +		return IRQ_NONE;
> +
>  	return IRQ_HANDLED;
>  }

[Severity: Medium]
If hd3ss3220_set_role() fails after INT_STATUS has already been cleared,
can this silently drop the state transition and misreport the handled
interrupt as IRQ_NONE?

Previously, an I2C read error in hd3ss3220_get_attached_state() left
INT_N asserted so level-low IRQs could retry.  Now INT_N is already
deasserted, leaving role and VBUS stale until the next event, while
returning IRQ_NONE makes irq_thread_fn() count it as unhandled.

> @@ -512,10 +513,6 @@ static int hd3ss3220_probe(struct i2c_client *client)
>  	if (ret < 0)
>  		goto err_unreg_port;
> =20
> -	ret =3D hd3ss3220_set_role(hd3ss3220);
> -	if (ret < 0)
> -		goto err_unreg_port;
> -
>  	ret =3D regmap_read(hd3ss3220->regmap, HD3SS3220_REG_CN_STAT_CTRL, &dat=
a);
>  	if (ret < 0)
>  		goto err_unreg_port;
> @@ -528,6 +525,10 @@ static int hd3ss3220_probe(struct i2c_client *client)
>  			goto err_unreg_port;
>  	}
> =20
> +	ret =3D hd3ss3220_set_role(hd3ss3220);
> +	if (ret < 0)
> +		goto err_unreg_port;
> +
>  	if (client->irq > 0) {
>  		ret =3D devm_request_threaded_irq(&client->dev, client->irq, NULL,
>  					hd3ss3220_irq_handler, IRQF_ONESHOT,

[Severity: Medium]
Can moving hd3ss3220_set_role() between clearing INT_STATUS and
devm_request_threaded_irq() permanently wedge falling-edge interrupts?

hd3ss3220_set_role() performs sleeping I2C, role-switch, and VBUS
regulator calls while client->irq is still disabled:

hd3ss3220_probe()                 Hardware
  clear INT_STATUS (INT_N high)
  hd3ss3220_set_role()
    ...                           attach/detach sets INT_STATUS
                                  (INT_N pulled low, IRQ disabled)
  devm_request_threaded_irq()
    qpnpint_irq_unmask()          <-- clears LATCHED_CLR; INT_N stays low

On falling-edge platforms like arch/arm64/boot/dts/qcom/lemans-evk.dts
(IRQ_TYPE_EDGE_FALLING on pmm8654au_2_gpios), qpnpint_irq_unmask() writes
QPNPINT_REG_LATCHED_CLR when enabling a disabled IRQ, discarding the edge
that occurred during hd3ss3220_set_role().

Because the HD3SS3220 holds INT_N low until INT_STATUS is cleared, no
future falling edge arrives, leaving the port with stale role and VBUS
state and permanently losing further interrupts.

Requesting client->irq before clearing INT_STATUS and calling
hd3ss3220_set_role() would avoid this unmonitored window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hd3ss3220-=
irq-v1-0-47cf854dcb42@flipper.net?part=3D2
