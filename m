Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027353;
	b=LxTO6LnUdG4CTZtrmr29JjuXuUU3wxQvNepiAWw46zUzoZVFRfy9UnDCBXZIBN4rd6rn
	 uK8d+5aI7XTNluz1X3jE5UIZvc91FNLX/q7YFx6eZpxzTbazx/iXRkVcx9oTXBU3TGgOo
	 6MKxWPtaioX2MIL86B0npXzM/+/FCTAVB5iuIr8LahQ2W1QbhiBogAQJVHMgubyj0V27+
	 NfqKZYqlUiG1nsjgzSyrbLZIGs0gKfxbbkkbsKHrV3KlnmpWKTpI5oFiC/XesqY1fnRu6
	 8xMIGXO2lhtpT99TOeASCI+rHT7++QX/GArRINw4TzEv7Txoo45Ls+kbBB/H8F7Fr0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ypO40TR3Cn0Pha0QHYTj29q2Jnh3AMTSxoFRJ5R4tSc=;
	b=eTS5vwlhMEKcU0WDh9B1XMScshHAHF9VdoHWI9knwjUGGGHhcHxl7DgNJurLCG9hPCxo
	 8WFU35vf65Io4Sxlx4zNdgutWaOg1BV4L6W+Q8TDQPe9R2z6W/n1sMX2k1o3edldThDyg
	 NSxBs95fGo2uwVICUlffcu32Z+Ybx0RutVXfQbyYn1LkkNVHWd5iiRL77hSnNX7AiRRYb
	 LRYeGhBcEGSqLbt6z7RkRpAUTtfHBsJeMfs529ZnlP1WrB5TJ19dBvgwPSPYoF8r6Y7hh
	 KBI7lh00JC3SksBsyvPlZIOM5ntHpxSC1lGeYXtJs35OB8F0DkmYHhMk3pVNFHQjYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azJDLrcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD94606A31A;
	Wed, 23 Dec 2026 12:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azJDLrcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B48A1F000D9;
	Wed, 23 Dec 2026 12:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027352;
	bh=ypO40TR3Cn0Pha0QHYTj29q2Jnh3AMTSxoFRJ5R4tSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=azJDLrcJDpOZnxbx9anBf92EhSFugETv3p2dOT862HNYOyb3nbodjCu3Fgh2vKYYw
	 aIB97qwcV6Bg7DnItxwPqUqI8TTtTyANgCm/fjRd3ymIsERtt+aMBaBRtrqwIIvGUf
	 pqEVhKZ0zLoLK31sRUL6rClikJYA0cXwJh0arTES/p+5Zy2yn0/4txjpqV8CHDoM64
	 zBazJwzAL5xA6T8KwZbQBE+wxCyzqMkna/I4zMf7OXc2A3KptGBW8givDQ6SGsv57X
	 I3v9o3kVBhh+LydECCX6sUqNHyzo0BGfo0Yea49hINvcBrY/zpRDB5lsSM4I19jjFv
	 14e4GQreFpcDA==
Message-ID: <sashiko-outbox-286043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] usb: typec: ucsi: glink: Wake up the system on
 connector changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <687015eade2218a5635482cb0a086162022b1e76.1798025834.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
 <687015eade2218a5635482cb0a086162022b1e76.1798025834.git.tvlad744@gmail.com>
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
Date: Wed, 23 Dec 2026 12:02:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ucsi: glink: pmic_glink_ucsi_notify() relaxes wakeup before
  con->work runs
- [Medium] ucsi: glink: sync_pending race skips pm_stay_awake() in
  notify callback
- [Medium] ucsi: glink: TOCTOU race on sync_pending breaks wakeup
  handoff in callback
--

commit 6260c14c38d7f50bb309e756e61055eb5be558ef
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

usb: typec: ucsi: glink: Wake up the system on connector changes

This commit enables wakeup on the PMIC Glink UCSI auxiliary device so that
UCSI notifications wake the system from suspend-to-idle. It also holds the
device wakeup source across notify_work and reports connector changes seen
in CCI during in-flight commands as wakeup events.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56d=
f24@oss.qualcomm.com/ [1]

> diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi=
/ucsi_glink.c
> index b6c645138ba11..1775071347f04 100644
> --- a/drivers/usb/typec/ucsi/ucsi_glink.c
> +++ b/drivers/usb/typec/ucsi/ucsi_glink.c

[ ... ]

> @@ -316,16 +318,32 @@ static void pmic_glink_ucsi_write_ack(struct pmic_g=
link_ucsi *ucsi, const void *
>  static void pmic_glink_ucsi_notify(struct work_struct *work)
>  {
>  	struct pmic_glink_ucsi *ucsi =3D container_of(work, struct pmic_glink_u=
csi, notify_work);
> +	unsigned long flags;
>  	u32 cci;
>  	int ret;
> =20
>  	ret =3D pmic_glink_ucsi_read(ucsi->ucsi, UCSI_CCI, &cci, sizeof(cci));
>  	if (ret) {
>  		dev_err(ucsi->dev, "failed to read CCI on notification\n");
> -		return;
> +	} else {
> +		ucsi_notify_common(ucsi->ucsi, cci);
> +
> +		/*
> +		 * Notifications during a command bypass the pmic_glink wakeup.
> +		 * CCI has the connector until the change is acknowledged, so
> +		 * this can report the same change twice.
> +		 */
> +		if (UCSI_CCI_CONNECTOR(cci) && !(cci & UCSI_CCI_BUSY) &&
> +		    device_may_wakeup(ucsi->dev)) {
> +			pm_stay_awake(ucsi->dev);
> +			pm_system_wakeup();
> +		}
>  	}
> =20
> -	ucsi_notify_common(ucsi->ucsi, cci);
> +	spin_lock_irqsave(&ucsi->state_lock, flags);
> +	if (!work_pending(&ucsi->notify_work))
> +		pm_relax(ucsi->dev);
> +	spin_unlock_irqrestore(&ucsi->state_lock, flags);
>  }

[Severity: Medium]
Does pm_relax(ucsi->dev) here release the wakeup source too early, before
con->work has handled the connector change?

ucsi_notify_common() -> ucsi_connector_change() does not process the change
synchronously or hold a wakeup source; it only schedules con->work on
system_percpu_wq and returns. Because pm_stay_awake() is not reference-
counted, the pm_relax(ucsi->dev) immediately below deactivates the wakeup
source before ucsi_handle_connector_change() runs.

Under CONFIG_PM_AUTOSLEEP (or a userspace wakeup_count suspend manager),
try_to_suspend() can re-enter pm_suspend() before con->work reads
GET_CONNECTOR_STATUS, acknowledges the change, or emits uevents. Because
con->work runs on the non-freezable system_percpu_wq and
pmic_glink_ucsi_driver has no suspend callback calling ucsi_suspend(), an
immediate re-suspend can also run dpm_prepare() concurrently with
ucsi_handle_connector_change() -> typec_register_partner() ->
device_pm_add(), triggering "parent ... should not be sleeping" warnings
and racing with suspending devices.

> @@ -374,6 +392,7 @@ static void pmic_glink_ucsi_callback(const void *data=
, size_t len, void *priv)
>  {
>  	struct pmic_glink_ucsi *ucsi =3D priv;
>  	const struct pmic_glink_hdr *hdr =3D data;
> +	unsigned long flags;
> =20
>  	switch (le32_to_cpu(hdr->opcode)) {
>  	case UC_UCSI_READ_BUF_REQ:
> @@ -383,7 +402,12 @@ static void pmic_glink_ucsi_callback(const void *dat=
a, size_t len, void *priv)
>  		pmic_glink_ucsi_write_ack(ucsi, data, len);
>  		break;
>  	case UC_UCSI_USBC_NOTIFY_IND:
> +		spin_lock_irqsave(&ucsi->state_lock, flags);
>  		schedule_work(&ucsi->notify_work);
> +		/* notify_work relaxes it, also when it was queued already */
> +		if (!atomic_read(&ucsi->sync_pending))
> +			pm_stay_awake(ucsi->dev);
> +		spin_unlock_irqrestore(&ucsi->state_lock, flags);
>  		break;
>  	}
>  }

[Severity: Medium]
Can a concurrent UCSI command cause a queued wakeup notification to skip
pm_stay_awake(ucsi->dev) here?

CPU0                                CPU1
pmic_glink_rpmsg_callback()
  pmic_glink_ucsi_is_response() -> false (sync_pending =3D=3D 0)
  __pm_stay_awake(pg->ws)
  queue pg->deliver_work
                                    pmic_glink_ucsi_sync_control()
                                      atomic_inc(&ucsi->sync_pending)
pmic_glink_deliver_work()
  pmic_glink_ucsi_callback()
    schedule_work(&ucsi->notify_work)
    if (!atomic_read(&ucsi->sync_pending))  <-- false, skips pm_stay_awake
  __pm_relax(pg->ws)

Once pmic_glink_deliver_work() drains pg->events and calls __pm_relax(pg->w=
s),
neither wakeup source is active while ucsi->notify_work is still pending.
Under autosleep, the system can re-suspend before notify_work reads CCI or
calls ucsi_notify_common().

[Severity: Medium]
Is there also a race in the opposite direction when ucsi->sync_pending drops
from 1 to 0 between pmic_glink_ucsi_is_response() and
pmic_glink_ucsi_callback()?

CPU0                                CPU1
pmic_glink_rpmsg_callback()
  pmic_glink_ucsi_is_response() -> true (sync_pending =3D=3D 1)
  pmic_glink_dispatch_response()
                                    pmic_glink_ucsi_sync_control()
                                      atomic_dec(&ucsi->sync_pending)
    pmic_glink_ucsi_callback()
      if (!atomic_read(&ucsi->sync_pending))  <-- true
        pm_stay_awake(ucsi->dev)              <-- spurious wakeup event

Because pmic_glink_ucsi_sync_control() updates sync_pending without shared
locking, a command completion dispatched directly via
pmic_glink_dispatch_response() can see sync_pending =3D=3D 0 in the callbac=
k and
spuriously activate ucsi->dev's wakeup source, bumping wakeup counts even
when no connector change is pending. Passing whether the message was queued
as a wakeup event from pmic_glink instead of re-reading sync_pending would
avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798025833.gi=
t.tvlad744@gmail.com?part=3D6
