Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900293;
	b=Hxdo7HIDJWF1BrXx20pmOBdlIEP0WZ0NtCTzFO2rB7Uxz2SICm0L6XM/eNp16f2yILn5
	 QCPBRd/PQXUTSIH4N3/+c9Xc4MuCqLLPQew5cqk+N2tJxrHxaWsfma7psvB8Yux4ZM0nX
	 PLcAr2VTlgfMgwJP5xu411aRRXiaHBXWHniZx3HJe5RQp3dA4I7MxCUndpfZO518RwIKQ
	 uq0cWQKITFDDO+H+GQBEWh2eeuath5TDrdJe2aTyx3k50In6q9k/BBEZ9m6W0BGO+mz4o
	 5BUk+e9Kg8WARLJlDURXeWW7UDm7MhcnXHsX22OFDYN1CdkaVJcsP+z1Ao8bsIvvkzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WjA+eoXiGJPd2/iAOsphdRAYFGeqWM2lqkWQPqmy2Ak=;
	b=4KWgpgctt+ryFjdDwn3QkOE4x5IeIEJYaBU05o5AeIYGL862QsrwPOIQo+8ayY9JmHc1
	 3zgjXYw6s0T3hh5MNQOFxpGYx+0TE35vm0ZDakUDtDaHqjZTJh0z6hfaMKmtXuXeTvmIg
	 jpCH1CA4EntrbWDqfinEsa9a/qtVb1k3HAfeBS6WJi5Xp/H54n8+O9fiyV6MUWmy2311r
	 AVDhgeBvPHJOx8abbEcfLQgFPSDUq/DeT63ZjDXbI0SAY0z4Kk0Ad7MQG106B5SQVNli6
	 I1S9u/Rpl0yEdNnVmNcRmEW+XKTJ5XjMX0XOXo1Wp/bq2Ug4L3bqHnLFAlLWbk20K5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dhi//D6S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D07606A31F;
	Sat,  2 Jan 2027 14:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhi//D6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E65D31F000C4;
	Sat,  2 Jan 2027 14:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900293;
	bh=WjA+eoXiGJPd2/iAOsphdRAYFGeqWM2lqkWQPqmy2Ak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dhi//D6SjAIEU0fWj+J0SDA7sPcSvw6qbs7cqnMz6RzSsUWZnxcffHe3UIFcVdWyl
	 oHBZafDg0RuFMtBCxL2qxps+m7GVWqB67CtZlyxG92u5aopnGfQrtMomA+wExkd/+L
	 tWbXIK9LVNV5z+YAejlyvMKkH5SNfsu5e6iEpvezNXXpjAObyOKxuEn+U5tMb7SyW0
	 atChf0Y7Nb9N9bDpiwpPJXVUHJC0OmENz2PlOf++rAKzndd/jOvyLLUTfKxZHVo06N
	 /P4KvwkJWAb19EC/oxTMpM+oe1AovXeyxdMFG1PcOAb6YDvvB1+Qi4p4JsfFnmqZ3Y
	 aa+xL4+C9aMuw==
Message-ID: <sashiko-outbox-295532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 4/4] usb: typec: fusb302: Switch the sink path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102141828.719aefa1e151bf80@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
 <20270102141828.719aefa1e151bf80@lapis-mainline>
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
Date: Sat, 02 Jan 2027 14:31:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: typec: fusb302: untracked boot-enabled vbus-sink left
  closed
--

commit 2cc5be3ff86e08ede51a5899b9e86bb825ecf95f
Author: Utsav Balar <utsavbalar1231@gmail.com>

usb: typec: fusb302: Switch the sink path

This commit adds support for controlling an optional vbus-sink regulator
in the FUSB302 driver, opening one power path before closing the other
when TCPM updates VBUS and charge state.

> diff --git a/drivers/usb/typec/tcpm/fusb302.c b/drivers/usb/typec/tcpm/fu=
sb302.c
> index 67f29937eec29..4b7914d3843fc 100644
> --- a/drivers/usb/typec/tcpm/fusb302.c
> +++ b/drivers/usb/typec/tcpm/fusb302.c

[ ... ]

> @@ -787,6 +788,32 @@ static int tcpm_set_vconn(struct tcpc_dev *dev, bool=
 on)
>  	return ret;
>  }
> =20
> +static int fusb302_set_charge(struct fusb302_chip *chip, bool charge)
> +{
> +	int ret =3D 0;
> +
> +	if (chip->charge_on =3D=3D charge) {
> +		fusb302_log(chip, "charge is already %s", str_on_off(charge));
> +		return 0;
> +	}
> +
> +	if (chip->vbus_sink) {
> +		if (charge)
> +			ret =3D regulator_enable(chip->vbus_sink);
> +		else
> +			ret =3D regulator_disable(chip->vbus_sink);
> +		if (ret < 0) {
> +			fusb302_log(chip, "cannot %s sink path, ret=3D%d",
> +				    str_enable_disable(charge), ret);
> +			return ret;
> +		}
> +	}
> +	chip->charge_on =3D charge;
> +	fusb302_log(chip, "charge :=3D %s", str_on_off(charge));
> +
> +	return 0;
> +}
> +
>  static int tcpm_set_vbus(struct tcpc_dev *dev, bool on, bool charge)
>  {
>  	struct fusb302_chip *chip =3D container_of(dev, struct fusb302_chip,
> @@ -794,6 +821,12 @@ static int tcpm_set_vbus(struct tcpc_dev *dev, bool =
on, bool charge)
>  	int ret =3D 0;
> =20
>  	mutex_lock(&chip->lock);
> +	/* Both paths may share a switch, so open one before closing the other =
*/
> +	if (!charge) {
> +		ret =3D fusb302_set_charge(chip, false);
> +		if (ret < 0)
> +			goto done;
> +	}

[Severity: High]
Can a boot-enabled vbus-sink regulator stay closed when chip->charge_on sta=
rts
as false?

Because chip->charge_on starts as false, fusb302_set_charge(chip, false)
returns 0 without opening a sink switch left closed at boot.  Relying on
regulator_init_complete() leaves an unused port's switch closed for 30
seconds, or permanently on late module probe or with regulator_ignore_unuse=
d.

On a multi-port board sharing a charger rail, the active port can negotiate
USB PD above 5V and backfeed that voltage onto an unattached port's VBUS
pin, risking overvoltage on a 5V sink and keeping port->vbus_vsafe0v false
in tcpm_init(), which blocks SRC_ATTACH_WAIT from reaching SRC_ATTACHED.

On boards with separate switches, tcpm_set_vbus(dev, true, false) also
enables chip->vbus while vbus-sink is still closed, shorting 5V VBUS into
the system rail.  Checking regulator_is_enabled(chip->vbus_sink) and opening
it before enabling chip->vbus would prevent simultaneous conduction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102141828.7594=
e14f3b2b21b3@lapis-mainline?part=3D4
