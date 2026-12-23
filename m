Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027463;
	b=M8duEH2I1/3YlAOxtPeLK8OLmONXIuI765EsqT2esKmlH806wQxgLs2vNOKBe+7gpkFg
	 5ucxT4zniBlaBYWwciIfIX8AeyDYLCk+sMUSvbp/+Htct7kUeggpWwaQz9Ak6GK62/Yhg
	 iwnOWcEhIpA8sxngidlKYX3ac17G27S8rbMOS4/4Rk8DKPzXIu+aM3uRFjDq1abIHUIvf
	 Rpt6QTaS+qdLkAJVJVP23pg7hSBqNj/bbVJJs2bixklmR0zf151VYfommvHqqZkz2kY/S
	 LoiVYQeMnykGTPifN/QaiKAikCMts2C8PQBkxlSkiVI4OFfm/Z/fG1NFNXu6xmtwlnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/54NF+M4goQwSWsvLQQHF3J73nSV1WOXfEKDTuhJhMk=;
	b=2Bk3NKjMq7sWA/56WUaordrKCi//5roiiSzKLAdgQD7PJl/0cUFPxs7W/vr0Aot/ytz7
	 oDwigQWYlmJrNrgEtys7uZKykdKyeYV+3FkpRuW3sRIFh/++xXz+QDuzilyP19rdzH8LU
	 mpixx6/tKa/Ufvr9Un7Z6edghHZmRqlqK2NcFFEHwLfK5WpXqWe7fUEq60YBPkoPnA/ak
	 mubF10WmZzn86ydwHKxWHaonykIdrnkLsgNq+eO6GHoxuar/15waIt3vmQ1xOAVaJ6vgl
	 tNOCjOAco+KMsosBwealqhaomr9eBAeFbM14U04xj/NB5eRSxPQLNIHgjpTzVjdEQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6RzH+Ge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8F3606A339;
	Wed, 23 Dec 2026 12:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6RzH+Ge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED84A1F000DD;
	Wed, 23 Dec 2026 12:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027463;
	bh=/54NF+M4goQwSWsvLQQHF3J73nSV1WOXfEKDTuhJhMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J6RzH+GeZXiM/w6aCxBcDMKZ1FrzJJt7tPrOMpO4DNobfg0rclwV4doW7xi48EeMY
	 r8Ufl9NptpRwiLZYsHpCUoqH522+EUWwfSMJAu4WefaHh0FbWpPP1dFWiD6mwOJa7c
	 1x3LC4jimys2hFTFprvlJctY7kbFztqw0CvGqCJRPeUSOgNelKmFif0qynaASBWg9s
	 kmi7ZVPL3FVSGB0W+TYuM9QI25UM5r+If7N3yRxQpgrhjO2YTamqMh/2CoY/K+f92Q
	 Bco8r9Hcpo3IpR8m0dd8Kq3ps1FvbiIHBqZkPvaGYt2K+uWwksdsFvEwOVxD32F6vf
	 LM9I5oqUA42yw==
Message-ID: <sashiko-outbox-286045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] power: supply: qcom_battmgr: Allow charger
 changes to wake up the system
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <1c7ad1897fab65e1384f69add1b520d835a3c8f5.1798025834.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
 <1c7ad1897fab65e1384f69add1b520d835a3c8f5.1798025834.git.tvlad744@gmail.com>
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
Date: Wed, 23 Dec 2026 12:04:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: supply: qcom_battmgr: false wakeup capability on
  SC8280XP/X1E80100
--

commit fcdc2a076b0f8da03e3a57405fc42f012df53ab2
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

power: supply: qcom_battmgr: Allow charger changes to wake up the system

This commit marks the qcom_battmgr device as wakeup capable and registers
a pmic_glink wakeup filter for USB and wireless charger notifications.

> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 539065978c1e7..946acfcd88678 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c

[ ... ]

> @@ -1888,6 +1908,11 @@ static int qcom_battmgr_probe(struct auxiliary_dev=
ice *adev,
>  					     "failed to register wireless charing power supply\n");
>  	}
> =20
> +	device_set_wakeup_capable(dev, true);
> +	ret =3D devm_add_action_or_reset(dev, qcom_battmgr_wakeup_cleanup, dev);
> +	if (ret)
> +		return ret;

[Severity: Low]
Should device_set_wakeup_capable() be skipped on QCOM_BATTMGR_SC8280XP and
QCOM_BATTMGR_X1E80100?

qcom_battmgr_is_charger_notification() only matches NOTIF_USB_PROPERTY and
NOTIF_WLS_PROPERTY, and those variants' firmware does not send charger
notifications.  Per Documentation/ABI/testing/sysfs-devices-power, devices
incapable of generating system wakeup events must not expose power/wakeup.

Exposing it misleads userspace into treating the device as wakeup capable
and allocates an unused wakeup_source when enabled.  Since
qcom_battmgr_probe() already branches on those variants right above, the
wakeup setup and filter can be restricted to the other variants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798025833.gi=
t.tvlad744@gmail.com?part=3D7
