Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490877;
	b=KB5Y47FqQb258yDgRnVmEoQ40BjvtoVMICYF1EJgSaxdA8egyfIB2lH+qhxS2ZNoBwAu
	 sO4Dy+eLM0HF2jGPkpg9BvWp+tbP0FVgIcAaL+3ggWaJFefwrGDRbZxFJ61IanRLiGKIp
	 QZIRWyZwojvmiAOfAKJ3DbdEP+JyI1y8A0sETkGP/KqLSrS4pLPR64uZ0kA/2k22M+VUX
	 SOIxtSoN9r0Av/tVHgqst3qhBp4F6JGV05GsOpzMs2A90XneglHhDk+5HNFX6UGApu2/j
	 Q6IQJinTCHJeEEWH5r2WkZgQ6dflggXYiSGJ9p7KPlVw8/2dw0mZNVGLP2OpFf9j9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=at7XIQBZirlXedjykFN83eldJH4jdBIspiHFyW7jsGE=;
	b=t4JUshr+D7z+VtT+9MoWBRU/cvp1xEkebPYJxgGTnpIcUFCKTAySbwYk77RTexfGGQ2Z
	 9BR0GmHmQc/H3ZRnTmawSVAzcFhPn58323hAGnl9Ep6kyqO+TaMLb6etQYOW0QPEnWhWh
	 6SMSwMxp0q+zgQ6DWpLsRfvTFP2rrIfVun+aMzpZ++9EsYzsI6HM/DXQGw3W5lyXc8Bev
	 5MtftSL0lKY8+JooTSfyxrXlHawQdPL3/AIaqD8kDHRgsh1d+74QqTUe1Ir7IzERho8+D
	 AWpKia1flHvAwoaoZcMHxyVlPuQLYZjbc4VlMHsfSKXw75WdsGa3bqAfrztW+Qf/NJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0LAdqEU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8171B606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0LAdqEU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7501F00936;
	Thu, 17 Dec 2026 07:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490877;
	bh=at7XIQBZirlXedjykFN83eldJH4jdBIspiHFyW7jsGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V0LAdqEUeDi6VsjxsQglN1Ahwl/dsM6e8GGZQ0D/luqAZ5Wae8Zk9tRzm8f5+30Sq
	 PzzDrGFC2KL7j2cNfcZA9CnZmKtX+rwS4IMCpjlNiLXSdJpGcZKsxvZuD6ePBNZbUM
	 //NxID0NlXitT3F3+5S/Qyxqf0k1Se1Uj7LqGtNSjMUlai7mJdR7X5A6fUsp2r8AKm
	 dSTESU+zgwZbUzseXQeSFQPO+XtgJpaQWItmhRR/GnEKeYJDqjce4zpm799RtyPb59
	 Zy9r6Y+24ppW8XoqmlLVCnOY2lp5To/oSUpWlxp3epJcWp47lnRlYS+39FhfcT6daA
	 +AXqq+wjI6HxQ==
Message-ID: <sashiko-outbox-274652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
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
Date: Thu, 17 Dec 2026 07:01:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: missing tCCDebounce-done IRQ for
  get_cc()
- [Medium] usb: typec: qcom-pmic-typec: get_cc() returns open instead of
  -EBUSY
--

commit 0b5cf78da8af34eecbfc36d568c1872fef35795e
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()

This commit updates qcom_pmic_typec_port_get_cc() to report both CC pins
as open until TYPEC_DEBOUNCE_DONE is set in TYPEC_MISC_STATUS_REG.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7e563..8709c20a18ab6 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -385,7 +385,8 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_de=
v *tcpc,
>  	*cc1 =3D TYPEC_CC_OPEN;
>  	*cc2 =3D TYPEC_CC_OPEN;
> =20
> -	if (!attached)
> +	/* The PMIC can report attachment before CC status is valid. */
> +	if (!attached || !(misc & TYPEC_DEBOUNCE_DONE))
>  		goto done;
> =20
>  	if (misc & SNK_SRC_MODE) {

[Severity: Medium]
Can suppressing attachment until TYPEC_DEBOUNCE_DONE is set cause TCPM to
miss a USB-C plug event?

When TCPM is in TOGGLING, _tcpm_cc_change() takes no action and schedules no
retry timer if both CC pins are reported as TYPEC_CC_OPEN.  It relies on a
later tcpm_cc_change() call once hardware debounce finishes.

qcom_pmic_typec_port_start() enables TYPEC_DEBOUNCE_DONE_INT_EN, which is
delivered on IRQ 0 (or-rid-detect-change), but pm8150b_port_res omits it and
pmic_typec_port_isr() only handles PMIC_TYPEC_CC_STATE_IRQ and
PMIC_TYPEC_ATTACH_DETACH_IRQ.

If hardware does not emit another edge on those two IRQs after tCCDebounce
completes, TCPM stays stuck in TOGGLING until replug.  Wiring up
PMIC_TYPEC_OR_RID_IRQ in pm8150b_port_res and pmic_typec_port_isr() would
notify TCPM when debounce completes.

[Severity: Medium]
Should this return -EBUSY instead of 0 with TYPEC_CC_OPEN when attached is
true and TYPEC_DEBOUNCE_DONE is clear?

tcpm_pd_event_handler() calls _tcpm_cc_change() only when get_cc() returns =
0,
and ignores non-zero returns like the -EBUSY used for debouncing_cc directly
above.

If a CC IRQ runs while TCPM is already in an attached state such as SRC_REA=
DY
or SNK_READY and hardware is transiently re-debouncing CC, returning
TYPEC_CC_OPEN makes _tcpm_cc_change() treat the port as disconnected and te=
ar
down the connection.

Returning -EBUSY when attached && !(misc & TYPEC_DEBOUNCE_DONE) avoids
spurious disconnects while keeping attach suppression in unattached states.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217064531.7172=
5-1-vladislav.poplavskiy2004@gmail.com?part=3D1
