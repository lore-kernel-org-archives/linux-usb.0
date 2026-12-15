Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348250;
	b=BaCa3bhJRoCV4OC+WSJ6rs71NMic3/akdGrxV3XluibGSFxzQF/mUPydL2QgEDpfvep6
	 8VRVqLZgwGnbjPs7I68zSYQEt1xGnyBFq1t/igWGFPViaT9tvWe4OVYuA2bXOmUVBSv7Z
	 zgEwFdxA9IMW0jeZddHT0E4LyYwZ7YuqZlZyXCY6yPujb0jIaUsj3rkYbdA+ZSuO0huQe
	 +OJv+qS6BYL34cClmdada9V3PLe40YITizxjUyAUWdjlKj83AffjzlGl3lr+7DQwSkuIs
	 6WgBMUOgOrWRsSpmyfTuQjZvcTm9/ejNfN6XVYbtX9mZSGXFbioORzgpE4h5BeuXStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X2aHySRUtUxilY6/MWsSLer0QcMHuEGfeq0BH84lxdU=;
	b=3Y3NQcJWqu5Y5PYovvcHaKYZB1ERrCdG2x5b8ghnT7aS3INgualU/eoann7hFML6FhmE
	 CxE02EORYbYo2X4M24JkLcn+9eiDxlASnP7x6KFrq+CYwe5blXiX9TNr2T0RNk8gET8bO
	 yolkAmOx7yjYUQYLKWmv8eAUwrWpSmD6xwbJGAIu7i5Ory1mDIV2A86OLuL9uP637TGzP
	 /mROWYxwkArnhaD4vigP9lmcgvojY8oGl0BSdhMQscYGnvlsWXPz3ig8C/FAOqbwDkb4b
	 SC2lqMTbc3POg4Kw37vJrqsMOGmHmDhQxuOFelhP8dGsxLx5YZoi6w/kd59s9LVSIig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSfAh5Pq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7330E606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSfAh5Pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3958E1F00936;
	Tue, 15 Dec 2026 15:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348250;
	bh=X2aHySRUtUxilY6/MWsSLer0QcMHuEGfeq0BH84lxdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lSfAh5PqH2huA7/1V/BB7rg5sl2PcWIixZLQZ0Z4z7yoSmRg3jpcFAttlat26CXNT
	 cPEHDtDENId/DxlqCA1XacEHQerrcRTUhoUba3D+MNRoTIFO2AAL8Djz/8kjHfF+eR
	 6QOTB1BBIyt/FWYUeVlxw5txBs59Ihg+xU/BUgCb+ONbVPV862/SgSzrJoMzTefgUz
	 IIj47OAb2iDcALzBJI4lldRrHxnw8EX5t3ujg/EIFW87BL/wpld/nNf489Zm9Jlcbc
	 cyoZ9+9sUQlDrj44+fezsV3MbdGdY18pCruykdKjoeGOEQvSIhxiW7Byw22gi8mfBU
	 nQhIx+vmKJSrA==
Message-ID: <sashiko-outbox-270940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the
 PHY for each PD session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <89ef9ac354a76e756273a14c5557a510ce8b0c8f.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
 <89ef9ac354a76e756273a14c5557a510ce8b0c8f.1797346316.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Tue, 15 Dec 2026 15:24:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: rx_on stays stale when
  set_pd_rx(false) fails
- [Medium] usb: typec: qcom-pmic-typec: lazy disable_irq() replays stale
  IRQs on restart
--

commit cbf64c210dfb68b2dc48bdaff4d5ae2cf679e5a1
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: pdphy: reset the PHY for each PD session

This commit resets the PD PHY in qcom_pmic_typec_pdphy_set_pd_rx()
whenever RX is re-enabled after being off, while serializing RX state
updates with PHY start and stop.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/driver=
s/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 07eedf2805abc..f7c7952eb935d 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c

[ ... ]

> @@ -418,6 +425,55 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tc=
pc_dev *tcpc, bool on)
> =20
>  	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
> =20
> +	return ret;
> +}
> +
> +/*
> + * Start a PD session from a freshly reset PHY, as the downstream driver=
 does
> + * on every attach (pd_phy_open()): after a Hard Reset the PHY may other=
wise
> + * receive nothing at all. Keep its interrupts and the Hard Reset work o=
ut of
> + * the way meanwhile, and hand the RX buffer to the PHY before they are =
back.
> + */
> +static int qcom_pmic_typec_pdphy_restart(struct pmic_typec_pdphy *pmic_t=
ypec_pdphy)
> +{
> +	int i, ret;
> +
> +	for (i =3D 0; i < pmic_typec_pdphy->nr_irqs; i++)
> +		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
> +
> +	flush_work(&pmic_typec_pdphy->reset_work);
> +
> +	ret =3D pmic_typec_pdphy_reset(pmic_typec_pdphy, true);
> +
> +	for (i =3D 0; i < pmic_typec_pdphy->nr_irqs; i++)
> +		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
> +
> +	return ret;
> +}

[Severity: Medium]
Can disable_irq() here let stale pre-reset interrupts replay into the new
PD session?

The PM8150B PD PHY interrupts are edge-triggered on pmic_arb_irqchip, which
has no .irq_disable, and probe does not set IRQ_DISABLE_UNLAZY.  An edge
arriving before the PHY is disabled therefore latches IRQS_PENDING in
handle_edge_irq() and gets replayed by enable_irq() via software resend.

That can inject a spurious Hard Reset or RX interrupt into the freshly
reset session.  Setting IRQ_DISABLE_UNLAZY on the PD PHY IRQs masks them in
hardware on disable_irq() and lets qpnpint_irq_unmask() clear latched
interrupts before unmasking.

> +
> +static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool o=
n)
> +{
> +	struct pmic_typec *tcpm =3D tcpc_to_tcpm(tcpc);
> +	struct pmic_typec_pdphy *pmic_typec_pdphy =3D tcpm->pmic_typec_pdphy;
> +	int ret;
> +
> +	guard(mutex)(&pmic_typec_pdphy->rx_lock);
> +
> +	/* TCPM can request RX before start or after stop. */
> +	if (!pmic_typec_pdphy->started) {
> +		pmic_typec_pdphy->rx_on =3D on;
> +		return 0;
> +	}
> +
> +	/* TCPM also enables RX within a session, e.g. after a Soft_Reset */
> +	if (on && !pmic_typec_pdphy->rx_on)
> +		ret =3D qcom_pmic_typec_pdphy_restart(pmic_typec_pdphy);
> +	else
> +		ret =3D qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, on);
> +
> +	if (!ret)
> +		pmic_typec_pdphy->rx_on =3D on;

[Severity: Medium]
Can pmic_typec_pdphy->rx_on stay stuck at true if disabling RX fails?

TCPM ignores the return value of set_pd_rx(false) in tcpm_reset_port() and
HARD_RESET_START.  If qcom_pmic_typec_pdphy_write_rx_ack() returns an error
there, rx_on stays true, so the next set_pd_rx(true) skips
qcom_pmic_typec_pdphy_restart() and leaves the PHY unreset.

Updating rx_on whenever !on (e.g. if (!on || !ret)) ensures the next PD
session still restarts the PHY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797346316.gi=
t.vladislav.poplavskiy2004@gmail.com?part=3D3
