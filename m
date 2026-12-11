Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980868;
	b=LpQvYqjCv4vYjdVcqW1Og/noKw4tRzSJsoYiHSFgs8+Npp54xVWt4YeG0his+qSkv/+s
	 nroAphTpBRizpuFzu5WxLJ4hDVUsdDfIEv74bjGtf2cv1cn1vBWAmj3d5VotAkbslfqnc
	 nVc5ThZxV9BRl5kEmoixmGobebe8I+6ST2CEfdKkckvRZFF4TRS3VCg8FHa0B/W9p6UU5
	 yP/r0elvZ4m/s3BrxTUV5CLmHTGDsjFslpdbCdWTDYdf+3boT0jzz+7Tl4pS+QLMMeK6+
	 5X6GSSnE8vCGMZ4JtqY9JQCMkciIaDOio4/iWkTAFdRKV9RilTkvpV48bZta1Ta8u/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hQwb+CI+coX7wXBizqgTS4mTbUqG2QhNrjcd8SujveE=;
	b=ue6Vk1613LpoV84eBIiGg3SVntN4P6JA8VBWZmoVE1SIncY1QbqusoRmoWfVNWmLwGMB
	 Ropa0LPiiKrg187RN64xkVYFo/4lpOxu5sfFjT3nvRPtuXxE8hBxBJDXs/H4dPLS0wt1V
	 0rl2AKnbhmrsw5b6JXhMY3IYDI2EfLvruoMf/8b8BG9gUhMXqXZuHFe7CjCQ7OGesfQAw
	 EUtHy9dcCDS5mHE/222mZ29Ztr4cum1cLIjegi8mubeiyj1mDrjkcw6SmXb+UWw2dPcwK
	 eUUbw5mE58n4m0xjCn4j2+mvYyp+25P5Q94s5pwI+n8sL2fVA3Qyv4ONMOPSfWjqRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAQK9koc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96456606A329
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAQK9koc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FA101F0092B;
	Fri, 11 Dec 2026 09:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980868;
	bh=hQwb+CI+coX7wXBizqgTS4mTbUqG2QhNrjcd8SujveE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IAQK9koc9MqR0GtMa3qo2fkMpgf/Zqzj/0Lmqi4wppTo+OqAf618SzaNVTn70c/eJ
	 UiMIRfIJnAF78gP7Mght9up7QPvrzix49UU/r/vgI/4rhjNA/3ejv65wgDshwK1OsL
	 OUBmQxWxz57k9RCZ+wT6ME8DOeNS2ucfEbhF+n5rl87Pqb5UUplFCIUwlwNPt/gPVb
	 aWrCn7AFBIVfV0k+nuAEIJGoF/GiNYZpkwCrz06DjFv5T157c9KuewKeJdJBAzMZRQ
	 U5yF660eTm+MuvqWiWEg2LZDZx8qygc0XvqFRupk7dNzmsITkB5echf5dY+OlPh364
	 EA09En+qOWuOQ==
Message-ID: <sashiko-outbox-262991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY
 when enabling RX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <ccc3b6d43516c50e61cb8bbe8bd2a0f1e860a2ac.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
 <ccc3b6d43516c50e61cb8bbe8bd2a0f1e860a2ac.1796979655.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Fri, 11 Dec 2026 09:21:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: mid-session PHY reset in
  set_pd_rx()
- [Medium] usb: typec: qcom-pmic-typec: unlocked
  pmic_typec_pdphy_reset() races with IRQs
- [Medium] usb: typec: qcom-pmic-typec: FRAME_FILTER enabled before
  RX_ACKNOWLEDGE clear
--

commit 06ba6f92187707f3f696192f0535478ad281a34d
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: pdphy: reset the PHY when enabling RX

This commit resets the Qualcomm PMIC PD PHY in
qcom_pmic_typec_pdphy_set_pd_rx() whenever RX is enabled.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/driver=
s/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 35c30b29b4879..ccf0c16da1601 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c

[ ... ]

> @@ -412,6 +414,17 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tc=
pc_dev *tcpc, bool on)
>  	unsigned long flags;
>  	int ret;
> =20
> +	/*
> +	 * TCPM enables RX at the start of every PD session. Start it from a
> +	 * freshly reset PHY, as the downstream driver does on every attach:
> +	 * after a Hard Reset the PHY may otherwise receive nothing at all.
> +	 */
> +	if (on) {
> +		ret =3D pmic_typec_pdphy_reset(pmic_typec_pdphy);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can this reset tear down an active PD session when TCPM re-enters
SNK_WAIT_CAPABILITIES without disabling RX first?

In run_state_machine(), flows such as SOFT_RESET transmit PD_CTRL_ACCEPT
and transition straight into SNK_WAIT_CAPABILITIES while RX is still on.
pmic_typec_pdphy_reset() disables the PHY and sleeps for 400 to 500 us
right when the source begins sending Source_Capabilities, which can drop
frames or suppress auto-GoodCRC and trigger negotiation stalls or Hard
Resets.

Caching the RX enabled state and resetting only on a false-to-true
transition, like 1e61f6ab0878 ("usb: typec: fusb302: cache PD RX state"),
would keep the attach and Hard Reset recovery without disrupting live
sessions.

[Severity: Medium]
Is calling pmic_typec_pdphy_reset() outside pmic_typec_pdphy->lock safe
now that PD PHY IRQs are already enabled?

Previously pmic_typec_pdphy_reset() only ran in
qcom_pmic_typec_pdphy_start() before enable_irq().  At runtime,
PMIC_PDPHY_SIG_RX_IRQ can fire and schedule reset_work while a reset is
in progress:

CPU0                               CPU1
qcom_pmic_typec_pdphy_set_pd_rx()
  pmic_typec_pdphy_reset()
    qcom_pmic_typec_pdphy_disable()
    usleep_range(400, 500)
                                   qcom_pmic_typec_pdphy_sig_reset_work()
                                     spin_lock(&pdphy->lock)
                                     qcom_pmic_typec_pdphy_reset_on()
                                     qcom_pmic_typec_pdphy_reset_off()
                                       write FRAME_FILTER_REG <-- PHY off
                                     spin_unlock(&pdphy->lock)
    qcom_pmic_typec_pdphy_enable()

If reset_on() lands right after enable() instead, FRAME_FILTER_REG is
cleared while the PHY is supposed to be active; unlocked disable() can
also race with qcom_pmic_typec_pdphy_pd_receive() reading the RX buffer.
Since every user of pmic_typec_pdphy->lock runs in sleepable context,
converting it to a mutex (or disabling IRQs and flushing reset_work)
would serialize the reset.

> =20
>  	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
> =20
>  	ret =3D regmap_write(pmic_typec_pdphy->regmap,

[Severity: Medium]
Does enabling USB_PDPHY_FRAME_FILTER_REG inside pmic_typec_pdphy_reset()
before clearing USB_PDPHY_RX_ACKNOWLEDGE_REG here create a race with an
incoming frame?

qcom_pmic_typec_pdphy_enable() enables USB_PDPHY_EN_CONTROL_REG and calls
qcom_pmic_typec_pdphy_reset_off(), turning on frame reception before
set_pd_rx() writes 0 to USB_PDPHY_RX_ACKNOWLEDGE_REG:

CPU0                                hardware / MSG_RX_IRQ
qcom_pmic_typec_pdphy_set_pd_rx()
  pmic_typec_pdphy_reset()
    ...
    qcom_pmic_typec_pdphy_reset_off()
      write FRAME_FILTER_REG
                                    frame arrives, latches RX_BUFFER_TOKEN
                                    raises PMIC_PDPHY_MSG_RX_IRQ
  write RX_ACKNOWLEDGE_REG =3D 0      <-- releases buffer before pd_receive=
()

Clearing RX_BUFFER_TOKEN before qcom_pmic_typec_pdphy_pd_receive() reads
USB_PDPHY_RX_BUFFER_REG allows the next frame to overwrite the buffer.
Conversely, if USB_PDPHY_RX_ACKNOWLEDGE_REG still holds 1 from an earlier
set_pd_rx(false), frames arriving before it is cleared are discarded.
Clearing USB_PDPHY_RX_ACKNOWLEDGE_REG before enabling frame reception
would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796979655.gi=
t.vladislav.poplavskiy2004@gmail.com?part=3D3
