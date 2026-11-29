Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960822;
	b=N/fT0vQy8jO03L0V/TVZRAgOTsHp9xhcpD4l9o+Z6opKqB9LW5QcgMXyePnHr6gQxeya
	 8Nps1wxhwfksxyNiVJgXbfOiVCtG4dNEW/Q1Fn9goA7PQiy7Mga3+YGzN0lcWOtwTAj0D
	 HyMEHK8EyV7z/hsZ/2hapVUuexkmf01xpnKTMgFLPw23v/034pKU3189ttqLwajy3mc53
	 JznziBI0yyYn6JZUPtOb/w1zdDGEoGpTWzesKUMTcylaKF5IqklQfDTiaRfoyf1VQxA47
	 VwgTqRFJOMdXfYhi3h5tX1HE9r+yaVyz99txSoff+mvz29/jZOloNmBCs1b6u7bmcCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eVe4QH6uLpZJWfG6ZjNS+qlFaj/7pU18K5XngKwDCyE=;
	b=YoDPA7vx3eREWEyJRqAEWR6VqYfm9atZhGjRqHsJsezGo+8VRiBPvjTzGBKKgMPoVpmI
	 EENUNHgpJZERoUmsduh6BEijAC5pZVntSyERfPjeYQaGJ7NzY7ckxOiptjTcdLj703VAf
	 BOMbrlbL384+q1Hpj74KKdTMBJSrYab6iMZPsDfU7ZxTv2CiYQza4XlGh4AKRvG7LZtLH
	 6sHf6oEiKIx4a+Wq0+kTuXB/DgxGuTKuswxFsNJRlG5mlXLtREL/bqSfmJIckM6Oz8Uke
	 qnUoR2cPTAr2Zpu0rSC483FHTne4trlGJxYNrlgr/JX2Z/HJdAOOxSbakfhpR2Nd7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9duWO1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359E7606A325
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 14:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9duWO1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65AC1F00897;
	Sun, 29 Nov 2026 14:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960821;
	bh=eVe4QH6uLpZJWfG6ZjNS+qlFaj/7pU18K5XngKwDCyE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T9duWO1Xv3REv0Pce6Z42U1MVZx1AuYfhnpziDjcmT6LyYED5NAUK5ASCUATtWdPy
	 /PoQuC1SYYEf94JrylBnJUEf3jv4CM9ZsLgCk0IdFdqbhU3b/Xlo3/pj1PcoVZyvQk
	 FTBuG9Pk+wVPYE7CagbPzc3EAPonuBvnO8nRXsvJ+NwS5EWvX1S04yX40HoNH9cYtV
	 /Ngsl8yHvPTa+NngOduoH41TOj9EFAY1iRWEXq6174D9cungqoH+hxqsq0ok8hddEx
	 yZBWbMwPDbdPT1q414MLXiSMGn6EAOlSBOBm03TktvyjBzAUdl1Ti/BO8WJEGre4UU
	 mGXQ0vtaayWJA==
Message-ID: <sashiko-outbox-239668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] power: supply: qcom_battmgr: Allow charger
 changes to wake up the system
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129134442.579-6-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-6-tvlad744@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 14:00:21 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] power: supply: qcom_battmgr: missing TAOYAO variant in
  qcom_battmgr_probe()
--

commit 986e08901fb06b02155aeb9b0186523faacf2862
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

power: supply: qcom_battmgr: Allow charger changes to wake up the system

This commit marks the battery manager device as wakeup-capable on SM8350
and SM8550 variants and registers a PMIC GLINK wakeup filter for USB and
wireless charger property notifications.

> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 69473ea753f66..9902192b29218 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c

[ ... ]

> @@ -1896,6 +1911,13 @@ static int qcom_battmgr_probe(struct auxiliary_dev=
ice *adev,
>  	if (ret)
>  		return ret;
> =20
> +	if (battmgr->variant =3D=3D QCOM_BATTMGR_SM8350 ||
> +	    battmgr->variant =3D=3D QCOM_BATTMGR_SM8550) {
> +		device_set_wakeup_capable(dev, true);
> +		pmic_glink_client_set_wakeup_filter(battmgr->client,
> +						    qcom_battmgr_is_charger_notification);
> +	}

[Severity: Medium]
Should this condition also include QCOM_BATTMGR_TAOYAO (or check that
battmgr->variant is neither QCOM_BATTMGR_SC8280XP nor
QCOM_BATTMGR_X1E80100, matching the rest of the driver)?

QCOM_BATTMGR_TAOYAO uses the SM8350 firmware protocol, registers
sm8350_usb_psy_desc and sm8350_wls_psy_desc, and receives
NOTIF_USB_PROPERTY and NOTIF_WLS_PROPERTY notifications, so excluding it
leaves charger wakeup unavailable on xiaomi,taoyao-pmic-glink platforms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129134442.579-=
1-tvlad744@gmail.com?part=3D5
